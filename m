From: "Ben Mares" <services-git-throwaway2@tensorial.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] micromamba: simplify by copying executable from mamba-cpp
Date: Wed, 10 Dec 2025 11:25:44 +0000
Message-ID: <469562.patch.8f4adb3266d1@nixpkgs.nixlore.dev>
In-Reply-To: <469562@nixpkgs.nixlore.dev>
References: <469562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469562/commits/8f4adb3266d17571a9c5da0c62199df0ec426fda
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a744485573e0718a6a2ae0785f6869b062b1ed7)
---
 pkgs/by-name/mi/micromamba/package.nix | 48 +++++++++++++++++++++++---
 1 file changed, 44 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/micromamba/package.nix b/pkgs/by-name/mi/micromamba/package.nix
index 792aabefc629..6c6ed46282bd 100644
--- a/pkgs/by-name/mi/micromamba/package.nix
+++ b/pkgs/by-name/mi/micromamba/package.nix
@@ -2,9 +2,11 @@
   lib,
   stdenv,
   mamba-cpp,
+  testers,
+  runCommand,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "micromamba";
   version = mamba-cpp.version;
 
@@ -14,12 +16,50 @@ stdenv.mkDerivation {
 
   installPhase = ''
     mkdir -p $out/bin
-    ln -s ${mamba-cpp}/bin/mamba $out/bin/micromamba
+
+    # We copy the binary instead of symlinking.
+    # Mamba determines its identity (mamba vs micromamba) by reading /proc/self/exe.
+    # If we symlink, it resolves to 'mamba', causing shell init scripts to fail.
+    # Ref: <https://github.com/NixOS/nixpkgs/pull/460788#issuecomment-3585230714>
+    cp ${mamba-cpp}/bin/mamba $out/bin/micromamba
   '';
 
+  passthru.tests = {
+    # 1. Standard version check
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "micromamba --version";
+    };
+
+    # 2. Regression test for the shell initialization issue
+    # This ensures that after sourcing the shell hook, `micromamba activate` works.
+    # If the binary were a symlink resolving to 'mamba', the hook would define a
+    # `mamba()` function instead of `micromamba()`, causing `micromamba activate` to fail.
+    shell-init =
+      runCommand "test-micromamba-shell-hook"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          # The shell hook includes 'complete' commands for bash completion,
+          # which fail in non-interactive bash. We temporarily ignore errors
+          # during eval since we only care about the function definition.
+          set +e
+          eval "$(micromamba shell hook --shell bash)" 2>/dev/null
+          set -e
+
+          # Test that the micromamba function works (not mamba).
+          # If shell initialization fails above, then we expect to see an
+          # error beginning with something like:
+          #     'mamba' is running as a subprocess and can't modify the parent shell.
+          micromamba activate
+
+          touch $out
+        '';
+  };
+
   meta = mamba-cpp.meta // {
     maintainers = with lib.maintainers; [ mausch ];
     mainProgram = "micromamba";
   };
-
-}
+})
