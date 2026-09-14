From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lgogdownloader: modernize
Date: Mon, 14 Sep 2026 02:19:00 +0000
Message-ID: <563063.patch.eb2bb167f80d@nixpkgs.nixlore.dev>
In-Reply-To: <563063@nixpkgs.nixlore.dev>
References: <563063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563063/commits/eb2bb167f80d008b863a67f2324335867b375951
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lg/lgogdownloader/package.nix | 24 ++++++++++++----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/lg/lgogdownloader/package.nix b/pkgs/by-name/lg/lgogdownloader/package.nix
index 8fe541633b32..cb90033d82e4 100644
--- a/pkgs/by-name/lg/lgogdownloader/package.nix
+++ b/pkgs/by-name/lg/lgogdownloader/package.nix
@@ -9,9 +9,10 @@
   html-tidy,
   jsoncpp,
   ninja,
-  pkg-config,
+  nix-update-script,
   rhash,
   tinyxml-2,
+  versionCheckHook,
   zlib,
 }:
 
@@ -19,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "lgogdownloader";
   version = "3.19";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "Sude-";
     repo = "lgogdownloader";
@@ -37,24 +41,22 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     html-tidy
     jsoncpp
-    liboauth
     rhash
     tinyxml-2
     zlib
   ];
 
-  passthru.tests = {
-    version = testers.testVersion { package = finalAttrs.finalPackage; };
-  };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  preVersionCheck = ''
+    export HOME=$TMPDIR
+  '';
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "lgogdownloader";
-    homepage = "https://github.com/Sude-/lgogdownloader";
-    license = lib.licenses.wtfpl;
-    # qtbase requires a sandbox profile with read access to /usr/share/icu.
-    # To prevent build failures in CI, we disable Darwin support when the GUI is enabled.
-    platforms = lib.platforms.linux ++ lib.optionals (!enableGui) lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ _0x4A6F ];
   };
 })
