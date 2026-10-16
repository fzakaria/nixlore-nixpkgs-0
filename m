From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: fix build in Darwin sandbox
Date: Fri, 16 Oct 2026 22:09:36 +0000
Message-ID: <575005.patch.f62456fbedef@nixpkgs.nixlore.dev>
In-Reply-To: <575005@nixpkgs.nixlore.dev>
References: <575005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575005/commits/f62456fbedefd334350beccdc34afcd7923f73d9
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The default NIX_STATE_DIR is not accessible, so override with env var.
- Recursive Nix tests fail in the sandbox, so disable on Darwin

Assisted-by: Pi (Claude Opus 5.5)
---
 .../nix/modular/src/libexpr-tests/package.nix |  4 ++++
 .../modular/src/libflake-tests/package.nix    | 20 +++++++++++++------
 .../nix/modular/tests/functional/package.nix  |  5 +++++
 3 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/package-management/nix/modular/src/libexpr-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libexpr-tests/package.nix
index 1d5c72928778..cf309411d42b 100644
--- a/pkgs/tools/package-management/nix/modular/src/libexpr-tests/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libexpr-tests/package.nix
@@ -47,6 +47,10 @@ mkMesonExecutable (finalAttrs: {
               export HOME="$PWD/home-dir"
               mkdir -p "$HOME"
             ''
+            # fix in Darwin sandbox
+            + lib.optionalString stdenv.hostPlatform.isDarwin ''
+              export NIX_STATE_DIR="$TMPDIR/var/nix"
+            ''
             + ''
               export _NIX_TEST_UNIT_DATA=${resolvePath ./data}
               ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
diff --git a/pkgs/tools/package-management/nix/modular/src/libflake-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libflake-tests/package.nix
index 869b5b4c404e..6ca73890fe74 100644
--- a/pkgs/tools/package-management/nix/modular/src/libflake-tests/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libflake-tests/package.nix
@@ -44,12 +44,20 @@ mkMesonExecutable (finalAttrs: {
             meta.broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
             buildInputs = [ writableTmpDirAsHomeHook ];
           }
-          ''
-            export _NIX_TEST_UNIT_DATA=${resolvePath ./data}
-            export NIX_CONFIG="extra-experimental-features = flakes"
-            ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
-            touch $out
-          '';
+          (
+            ''
+              export _NIX_TEST_UNIT_DATA=${resolvePath ./data}
+              export NIX_CONFIG="extra-experimental-features = flakes"
+            ''
+            # fix in Darwin sandbox
+            + lib.optionalString stdenv.hostPlatform.isDarwin ''
+              export NIX_STATE_DIR="$TMPDIR/var/nix"
+            ''
+            + ''
+              ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
+              touch $out
+            ''
+          );
     };
   };
 
diff --git a/pkgs/tools/package-management/nix/modular/tests/functional/package.nix b/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
index a4a148ed7f5e..425a86e3f3fd 100644
--- a/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
+++ b/pkgs/tools/package-management/nix/modular/tests/functional/package.nix
@@ -71,6 +71,11 @@ mkMesonDerivation (finalAttrs: {
     ''
       cd $(readlink -e $PWD)
       echo $PWD | grep tests/functional
+    ''
+    # recursive Nix fails in Darwin sandbox
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace recursive.sh \
+        --replace-fail "enableFeatures 'recursive-nix'" "skipTest 'Darwin sandbox denies access to root channels'"
     '';
 
   mesonCheckFlags = [
