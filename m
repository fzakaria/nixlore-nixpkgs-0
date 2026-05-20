From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msedit: 1.2.1 -> 2.0.0
Date: Wed, 20 May 2026 20:44:00 +0000
Message-ID: <522371.patch.7e2ae9703b2b@nixpkgs.nixlore.dev>
In-Reply-To: <522371@nixpkgs.nixlore.dev>
References: <522371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522371/commits/7e2ae9703b2b27465cfde1306a7461978de8b72f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msedit/package.nix | 67 ++++++++++++++++++++++--------
 1 file changed, 50 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ms/msedit/package.nix b/pkgs/by-name/ms/msedit/package.nix
index 3319b3e30d9a..784fb59af564 100644
--- a/pkgs/by-name/ms/msedit/package.nix
+++ b/pkgs/by-name/ms/msedit/package.nix
@@ -4,25 +4,44 @@
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
+  desktopToDarwinBundle,
+  copyDesktopItems,
+  iconConvTools,
+  installShellFiles,
   nix-update-script,
   icu,
 }:
+let
+  # Needs a hardcoded SONAME for some reason.
+  icuMaj = lib.versions.major icu.version;
+
+  # The library path needed to run properly
+  rpathAppend = lib.makeLibraryPath [ icu ];
+in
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
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-r7AR6Mf13UUeooPV5/8gyp7HvmOeSaOJNotWWqU10SQ=";
 
   # Requires nightly features
   env = {
-    RUSTC_BOOTSTRAP = 1;
+    EDIT_CFG_ICUI18N_SONAME = "libicui18n.so.${icuMaj}";
+    EDIT_CFG_ICUUC_SONAME = "libicuuc.so.${icuMaj}";
+    EDIT_CFG_ICU_RENAMING_VERSION = icuMaj;
+
+    # For checkPhase to work
+    LD_LIBRARY_PATH = rpathAppend;
+
     # Without -headerpad, the following error occurs on x86_64-darwin
     # error: install_name_tool: changing install names or rpaths can't be redone for: ... because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
     NIX_LDFLAGS = toString (
@@ -32,26 +51,40 @@ rustPlatform.buildRustPackage (finalAttrs: {
     );
   };
 
+  nativeBuildInputs = [
+    copyDesktopItems
+    iconConvTools
+    installShellFiles
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
+  ];
+
   buildInputs = [
     icu
   ];
 
+  desktopItems = [
+    "assets/com.microsoft.edit.desktop"
+  ];
+
   # https://github.com/microsoft/edit/blob/f8bea2be191d00baa2a4551817541ea3f8c5b03e/src/icu.rs#L834
   # Required for Ctrl+F searching to work
-  postFixup =
-    let
-      rpathAppend = lib.makeLibraryPath [ icu ];
-    in
-    lib.optionalString stdenv.hostPlatform.isElf ''
-      patchelf $out/bin/edit \
-        --add-rpath ${rpathAppend}
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      ${stdenv.cc.targetPrefix}install_name_tool -add_rpath ${rpathAppend} $out/bin/edit
-    '';
+  postFixup = ''
+    icoFileToHiColorTheme assets/edit.ico edit "$out"
+    install -Dm444 assets/edit.svg "$out/share/icons/hicolor/scalable/apps/edit.svg"
+
+    installManPage assets/manpage/edit.1
+  ''
+  + lib.optionalString stdenv.hostPlatform.isElf ''
+    patchelf $out/bin/edit \
+      --add-rpath ${rpathAppend}
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    ${stdenv.cc.targetPrefix}install_name_tool -add_rpath ${rpathAppend} $out/bin/edit
+  '';
 
-  # Disabled for now, microsoft/edit#194
-  doInstallCheck = false;
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/edit";
 
