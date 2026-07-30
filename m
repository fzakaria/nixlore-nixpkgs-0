From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binaryen: add updateScript
Date: Thu, 30 Jul 2026 12:01:36 +0000
Message-ID: <547378.patch.8b7a3232059c@nixpkgs.nixlore.dev>
In-Reply-To: <547378@nixpkgs.nixlore.dev>
References: <547378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547378/commits/8b7a3232059c2226c4f606636d152407aa1cf8fd
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-5
---
 .../compilers/binaryen/default.nix            | 31 ++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
index 8868590af83f..52c5ca4c5ba9 100644
--- a/pkgs/development/compilers/binaryen/default.nix
+++ b/pkgs/development/compilers/binaryen/default.nix
@@ -9,6 +9,12 @@
   lit,
   nodejs,
   filecheck,
+  writeShellApplication,
+  common-updater-scripts,
+  curl,
+  jq,
+  nix,
+  nix-update,
 }:
 let
   testsuite = fetchFromGitHub {
@@ -103,5 +109,28 @@ stdenv.mkDerivation rec {
     ];
     license = lib.licenses.asl20;
   };
-  passthru.tests = { inherit emscripten; };
+  passthru = {
+    tests = { inherit emscripten; };
+    inherit testsuite; # For updateScript to use.
+    updateScript = lib.getExe (writeShellApplication {
+      name = "binaryen-update";
+      runtimeInputs = [
+        common-updater-scripts
+        curl
+        jq
+        nix
+        nix-update
+      ];
+      text = ''
+        nix-update binaryen
+
+        # keep the testsuite pin on binaryen's submodule pointer at the new tag
+        tag=$(nix eval --raw --file . binaryen.src.rev)
+        rev=$(curl -fsSL "https://api.github.com/repos/WebAssembly/binaryen/contents/test/spec/testsuite?ref=$tag" | jq -er .sha)
+        if [[ $rev != "$(nix eval --raw --file . binaryen.testsuite.rev)" ]]; then
+          update-source-version binaryen --source-key=testsuite --rev="$rev" --ignore-same-version
+        fi
+      '';
+    });
+  };
 }
