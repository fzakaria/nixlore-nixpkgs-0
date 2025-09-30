From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] Revert "cygwin: add hook to create executable links without .exe extension"
Date: Tue, 30 Sep 2025 16:23:55 +0000
Message-ID: <447520.patch.37d30157f7eb@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/37d30157f7ebdf6761d25826378a15770e191be0
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 81e4c5c1a496d5a570842e33a0eb6b66eba30664.
---
 pkgs/os-specific/cygwin/create-exe-links.sh | 21 ---------------------
 pkgs/stdenv/generic/make-derivation.nix     |  5 +----
 2 files changed, 1 insertion(+), 25 deletions(-)
 delete mode 100644 pkgs/os-specific/cygwin/create-exe-links.sh

diff --git a/pkgs/os-specific/cygwin/create-exe-links.sh b/pkgs/os-specific/cygwin/create-exe-links.sh
deleted file mode 100644
index 22858d6000bc..000000000000
--- a/pkgs/os-specific/cygwin/create-exe-links.sh
+++ /dev/null
@@ -1,21 +0,0 @@
-linkEXEs() {
-  if [ ! -d "$prefix" ]; then return; fi
-  (
-    set -e
-    shopt -s globstar nullglob
-
-    cd "$prefix"
-
-    local target
-    for target in {bin,libexec}/**/*.exe; do
-      if [[ -f "$target" && ! -e "${target%.exe}" ]]; then
-         local link
-         link=$(basename "$target")
-         echo "linkEXEs: creating link for $target" >&2
-         ln -s "$link" "${target%.exe}"
-      fi
-    done
-  )
-}
-
-fixupOutputHooks+=(linkEXEs)
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index b1b520c73121..cdfeb34a2411 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -475,10 +475,7 @@ let
           nativeBuildInputs
           ++ optional separateDebugInfo' ../../build-support/setup-hooks/separate-debug-info.sh
           ++ optional isWindows ../../build-support/setup-hooks/win-dll-link.sh
-          ++ optionals isCygwin [
-            ../../build-support/setup-hooks/cygwin-dll-link.sh
-            ../../os-specific/cygwin/create-exe-links.sh
-          ]
+          ++ optional isCygwin ../../build-support/setup-hooks/cygwin-dll-link.sh
           ++ optionals doCheck nativeCheckInputs
           ++ optionals doInstallCheck nativeInstallCheckInputs;
 
