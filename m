From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msedit: 1.2.1 -> 2.0.0
Date: Tue, 09 Jun 2026 10:06:13 +0000
Message-ID: <529863.patch.0da502fd0210@nixpkgs.nixlore.dev>
In-Reply-To: <529863@nixpkgs.nixlore.dev>
References: <529863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529863/commits/0da502fd0210884d4885fc9a648c4a7f6a3952ec
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msedit/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ms/msedit/package.nix b/pkgs/by-name/ms/msedit/package.nix
index 12a301fc8170..e92a75b23d58 100644
--- a/pkgs/by-name/ms/msedit/package.nix
+++ b/pkgs/by-name/ms/msedit/package.nix
@@ -5,20 +5,20 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
-  icu,
+  icu76,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "msedit";
-  version = "1.2.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "edit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sb73awgdajBKKW0QIpmKF6g9mIIS/1f0a6D/jQulnUM=";
+    hash = "sha256-9HoK5i0IimujfTQxDplBNJRO7qmD/S+SnLLnR95RHiQ=";
   };
 
-  cargoHash = "sha256-U8U70nzTmpY6r8J661EJ4CGjx6vWrGovu5m25dvz5sY=";
+  cargoHash = "sha256-r7AR6Mf13UUeooPV5/8gyp7HvmOeSaOJNotWWqU10SQ=";
 
   # Requires nightly features
   env = {
@@ -30,17 +30,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "-headerpad_max_install_names"
       ]
     );
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    # https://github.com/microsoft/edit/releases/tag/v2.0.0
+    # see section 'Additonal notes to Building & Packaging
+    EDIT_CFG_ICUUC_SONAME = "${lib.getLib icu76}/lib/libicuuc.so.76";
+    EDIT_CFG_ICUI18N_SONAME = "${lib.getLib icu76}/lib/libicui18n.so.76";
+    EDIT_CFG_ICU_RENAMING_VERSION = 76;
   };
 
   buildInputs = [
-    icu
+    icu76
   ];
 
   # https://github.com/microsoft/edit/blob/f8bea2be191d00baa2a4551817541ea3f8c5b03e/src/icu.rs#L834
   # Required for Ctrl+F searching to work
   postFixup =
     let
-      rpathAppend = lib.makeLibraryPath [ icu ];
+      rpathAppend = lib.makeLibraryPath [ icu76 ];
     in
     lib.optionalString stdenv.hostPlatform.isElf ''
       patchelf $out/bin/edit \
