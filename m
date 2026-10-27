From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/78] rocmPackages.rocm-bandwidth-test: remove
Date: Tue, 27 Oct 2026 04:27:12 +0000
Message-ID: <579527.patch.04ca578c0a80@nixpkgs.nixlore.dev>
In-Reply-To: <579527@nixpkgs.nixlore.dev>
References: <579527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579527/commits/04ca578c0a8067e16b27528a09ba6cd0000099b4
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream retired rocm_bandwidth_test during the TheRock 7.x series and
it has received no updates in nixpkgs since 6.3.3. No package depends on
it.

https://rocm.docs.amd.com/projects/rocm_bandwidth_test/en/latest/index.html

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../manual/release-notes/rl-2705.section.md   |  2 +-
 pkgs/development/rocm-modules/default.nix     |  8 ++--
 .../rocm-bandwidth-test/default.nix           | 43 -------------------
 3 files changed, 5 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 3b7a3b31f544..ca52eaea202c 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -22,4 +22,4 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- `rocmPackages.rocm-bandwidth-test` has been removed; upstream retired it.
diff --git a/pkgs/development/rocm-modules/default.nix b/pkgs/development/rocm-modules/default.nix
index b9617499a66a..14b993c1d83b 100644
--- a/pkgs/development/rocm-modules/default.nix
+++ b/pkgs/development/rocm-modules/default.nix
@@ -241,15 +241,15 @@ let
           ) { } attrPaths;
       };
 
-      rocm-bandwidth-test = self.callPackage ./rocm-bandwidth-test {
-        rocmPackages = self;
-      };
-
       rocm-tests = self.callPackage ./rocm-tests {
         rocmPackages = self;
       };
     }
     // lib.optionalAttrs config.allowAliases {
+      rocm-bandwidth-test = throw ''
+        'rocm-bandwidth-test' has been removed as it is no longer maintained upstream.
+      ''; # Added 2026-10-14
+
       rpp-opencl = throw ''
         'rpp-opencl' has been removed as it has been broken for a year and has no consuming packages.
         Use 'rpp' or 'rpp-cpu' instead.
diff --git a/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix b/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix
deleted file mode 100644
index f3f1b6709538..000000000000
--- a/pkgs/development/rocm-modules/rocm-bandwidth-test/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rocmPackages,
-  cmake,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rocm-bandwidth-test";
-  version = "6.3.3";
-
-  src = fetchFromGitHub {
-    owner = "ROCm";
-    repo = "rocm_bandwidth_test";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-dHyfYpRB13wUvim152nZ61McZOQ1zUZFx4dUo2vVqZM=";
-  };
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [ rocmPackages.rocm-runtime ];
-
-  cmakeFlags = [
-    (lib.cmakeFeature "ROCT_INC_DIR" "${rocmPackages.rocm-runtime}/include/libhsakmt")
-  ];
-
-  meta = {
-    description = "Bandwidth test for AMD GPUs supported by ROCm";
-    homepage = "https://github.com/ROCm/rocm_bandwidth_test";
-    changelog = "https://github.com/ROCm/rocm_bandwidth_test/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    mainProgram = "rocm-bandwidth-test";
-    maintainers = with lib.maintainers; [ fangpen ];
-    teams = [ lib.teams.rocm ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
