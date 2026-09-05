From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] llvmPackages.lldb: add version install check
Date: Sat, 05 Sep 2026 00:55:45 +0000
Message-ID: <560068.patch.4ccf89564889@nixpkgs.nixlore.dev>
In-Reply-To: <560068@nixpkgs.nixlore.dev>
References: <560068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560068/commits/4ccf89564889d787b6146843da9a2ab83146d062
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/lldb/default.nix    | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index 6931c62a6151..5fb0860f02b6 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -28,6 +28,7 @@
   fetchpatch,
   fetchpatch2,
   replaceVars,
+  versionCheckHook,
 }:
 
 let
@@ -35,6 +36,7 @@ let
     name = "lldb-dap";
     version = "0.2.0";
   };
+  canRunLldb = !enableManpages && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 in
 
 stdenv.mkDerivation (
@@ -152,18 +154,12 @@ stdenv.mkDerivation (
     ++ devExtraCmakeFlags;
 
     doCheck = false;
-    doInstallCheck = false;
-
-    # TODO: cleanup with mass-rebuild
-    installCheckPhase = ''
-      if [ ! -e ''${!outputLib}/${python3.sitePackages}/lldb/_lldb*.so ] ; then
-          echo "ERROR: python files not installed where expected!";
-          return 1;
-      fi
-      if [ ! -e "''${!outputLib}/lib/lua/${lua5_3.luaversion}/lldb.so" ] ; then
-          echo "ERROR: lua files not installed where expected!";
-          return 1;
-      fi
+    doInstallCheck = canRunLldb;
+
+    nativeInstallCheckInputs = lib.optionals canRunLldb [ versionCheckHook ];
+
+    preVersionCheck = ''
+      version=${release_version}
     '';
 
     postInstall =
