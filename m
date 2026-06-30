From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stremio-linux-shell: 1.0.0-beta.13 -> 1.0.0
Date: Tue, 30 Jun 2026 19:58:18 +0000
Message-ID: <537166.patch.cf34bebfb7bd@nixpkgs.nixlore.dev>
In-Reply-To: <537166@nixpkgs.nixlore.dev>
References: <537166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537166/commits/cf34bebfb7bd926754e91ce880ad36b3f91a4124
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:

- https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.0.0-beta.14
- https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.0.0-beta.15
- https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.0.0-beta.16
- https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.0.0

Diff: https://github.com/Stremio/stremio-linux-shell/compare/v1.0.0-beta.13...v1.0.0
(cherry picked from commit 01c4a5084bec4e06aea072d585e791285893b40f)
---
 .../allow-local-network-access.patch          |  15 ---
 .../better-server-path.patch                  |  13 --
 .../fix-getshaderinfolog-call.patch           |  21 ---
 .../st/stremio-linux-shell/package.nix        | 126 +++++++-----------
 4 files changed, 45 insertions(+), 130 deletions(-)
 delete mode 100644 pkgs/by-name/st/stremio-linux-shell/allow-local-network-access.patch
 delete mode 100644 pkgs/by-name/st/stremio-linux-shell/better-server-path.patch
 delete mode 100644 pkgs/by-name/st/stremio-linux-shell/fix-getshaderinfolog-call.patch

diff --git a/pkgs/by-name/st/stremio-linux-shell/allow-local-network-access.patch b/pkgs/by-name/st/stremio-linux-shell/allow-local-network-access.patch
deleted file mode 100644
index 524d20502b3b..000000000000
--- a/pkgs/by-name/st/stremio-linux-shell/allow-local-network-access.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/src/webview/app/mod.rs b/src/webview/app/mod.rs
-index 2c6125e..26ab73f 100644
---- a/src/webview/app/mod.rs
-+++ b/src/webview/app/mod.rs
-@@ -23,6 +23,10 @@ cef_impl!(
-                 CMD_SWITCHES.iter().for_each(|switch| {
-                     line.append_switch(Some(&CefString::from(switch.to_owned())));
-                 });
-+                line.append_switch_with_value(
-+                    Some(&CefString::from("disable-features")),
-+                    Some(&CefString::from("LocalNetworkAccessChecks")),
-+                );
-             }
-         }
- 
diff --git a/pkgs/by-name/st/stremio-linux-shell/better-server-path.patch b/pkgs/by-name/st/stremio-linux-shell/better-server-path.patch
deleted file mode 100644
index 8e7cb8d1370b..000000000000
--- a/pkgs/by-name/st/stremio-linux-shell/better-server-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/config.rs b/src/config.rs
-index 4eda395..679699f 100644
---- a/src/config.rs
-+++ b/src/config.rs
-@@ -70,7 +70,7 @@ pub struct ServerConfig {
- 
- impl ServerConfig {
-     pub fn new(current_dir: &Path) -> Self {
--        let file = current_dir.join(SERVER_FILE);
-+        let file = Path::new("@serverjs@").to_path_buf();
- 
-         Self { file }
-     }
diff --git a/pkgs/by-name/st/stremio-linux-shell/fix-getshaderinfolog-call.patch b/pkgs/by-name/st/stremio-linux-shell/fix-getshaderinfolog-call.patch
deleted file mode 100644
index 6a0af3cb1953..000000000000
--- a/pkgs/by-name/st/stremio-linux-shell/fix-getshaderinfolog-call.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/src/shared/renderer/utils.rs b/src/shared/renderer/utils.rs
-index be4a65d..1b944ad 100644
---- a/src/shared/renderer/utils.rs
-+++ b/src/shared/renderer/utils.rs
-@@ -1,6 +1,6 @@
- use std::{mem, ptr};
- 
--use gl::types::{GLenum, GLfloat, GLint, GLsizei, GLsizeiptr, GLuint};
-+use gl::types::{GLchar, GLenum, GLfloat, GLint, GLsizei, GLsizeiptr, GLuint};
- 
- use super::constants::BYTES_PER_PIXEL;
- 
-@@ -139,7 +139,7 @@ pub fn compile_shader(kind: GLenum, src: &str) -> GLuint {
-             gl::GetShaderiv(shader, gl::INFO_LOG_LENGTH, &mut len);
- 
-             let mut buffer = vec![0u8; len as usize];
--            gl::GetShaderInfoLog(shader, len, ptr::null_mut(), buffer.as_mut_ptr() as *mut i8);
-+            gl::GetShaderInfoLog(shader, len, ptr::null_mut(), buffer.as_mut_ptr() as *mut GLchar);
- 
-             panic!(
-                 "Shader compile error: {}",
diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
index 4a3f62c23a55..17ded49ee4a1 100644
--- a/pkgs/by-name/st/stremio-linux-shell/package.nix
+++ b/pkgs/by-name/st/stremio-linux-shell/package.nix
@@ -1,124 +1,89 @@
 {
   lib,
-  symlinkJoin,
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
   gitUpdater,
 
-  # buildInputs
-  atk,
-  cef-binary,
-  gtk3,
-  libayatana-appindicator,
-  libxkbcommon,
-  mpv,
-  openssl,
-
   # nativeBuildInputs
-  makeBinaryWrapper,
   pkg-config,
   wrapGAppsHook4,
 
+  # buildInputs
+  bashNonInteractive,
+  glib-networking,
+  gtk4,
+  libadwaita,
+  libepoxy,
+  libsoup_3,
+  mpv,
+  webkitgtk_6_0,
+
   # Wrapper
   addDriverRunpath,
-  libGL,
   nodejs,
 }:
 
-let
-  # Stremio expects CEF files in a specific layout
-  cef = symlinkJoin {
-    name = "stremio-linux-shell-cef";
-    paths = [
-      "${cef-binary}/Resources"
-      "${cef-binary}/Release"
-    ];
-  };
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stremio-linux-shell";
-  version = "1.0.0-beta.13";
+  version = "1.0.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Stremio";
     repo = "stremio-linux-shell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1f9IBNo5gxpSqTSIf8QuQOlf+sfRhohOmQTLRbX/OU8=";
+    hash = "sha256-iCX2YOF+I5oqnpOLnBKI5l7wRk4Ij8st2RTix5byu5c=";
   };
 
-  cargoHash = "sha256-wx5oF4uF9UMtKzfGxZKsy6mVjYaRD40dLuvaRtz8yE4=";
-
-  patches = [
-    # Chromium 142 stopped allowing local network access by default, which
-    # breaks the app's ability to communicate with the Stremio server.
-    ./allow-local-network-access.patch
-
-    # GLchar is u8 on aarch64
-    # Upstream PR: https://github.com/Stremio/stremio-linux-shell/pull/40
-    ./fix-getshaderinfolog-call.patch
-
-    # Patch server.js path so that we don't have to install it in $out/bin
-    ./better-server-path.patch
-  ];
+  cargoHash = "sha256-4hioDrZAlZbi7ilUvfZJAVJoFAJmrErhxuemkmpKeCM=";
 
   postPatch = ''
-    substituteInPlace src/config.rs \
-      --replace-fail "@serverjs@" "${placeholder "out"}/share/stremio/server.js"
-
-    substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
-      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
-    substituteInPlace $cargoDepsCopy/*/xkbcommon-dl-*/src/lib.rs \
-      --replace-fail "libxkbcommon.so.0" "${libxkbcommon}/lib/libxkbcommon.so.0"
-    substituteInPlace $cargoDepsCopy/*/xkbcommon-dl-*/src/x11.rs \
-      --replace-fail "libxkbcommon-x11.so.0" "${libxkbcommon}/lib/libxkbcommon-x11.so.0"
-  '';
-
-  # Don't download CEF during build
-  buildFeatures = [ "offline-build" ];
+    substituteInPlace data/com.stremio.Stremio.service \
+      --replace-fail "Exec=/app/bin/stremio" "Exec=$out/bin/stremio"
 
-  buildInputs = [
-    atk
-    cef
-    gtk3
-    libayatana-appindicator
-    libxkbcommon
-    mpv
-    openssl
-  ];
+    substituteInPlace data/stremio.sh \
+      --replace-fail "/app/libexec/stremio/stremio" "$out/libexec/stremio/stremio"
+  '';
 
   nativeBuildInputs = [
-    makeBinaryWrapper
     pkg-config
     wrapGAppsHook4
   ];
 
-  env.CEF_PATH = "${cef}";
-
-  strictDeps = true;
-  __structuredAttrs = true;
+  buildInputs = [
+    bashNonInteractive
+    glib-networking
+    gtk4
+    libadwaita
+    libepoxy
+    libsoup_3
+    mpv
+    webkitgtk_6_0
+  ];
 
   postInstall = ''
-    mkdir -p $out/share/applications
-    cp data/com.stremio.Stremio.desktop $out/share/applications/com.stremio.Stremio.desktop
+    install -Dm644 data/icons/com.stremio.Stremio.svg $out/share/icons/hicolor/scalable/apps/com.stremio.Stremio.svg
+    install -Dm644 data/com.stremio.Stremio.desktop $out/share/applications/com.stremio.Stremio.desktop
+    install -Dm644 data/com.stremio.Stremio.service $out/share/dbus-1/services/com.stremio.Stremio.service
+    install -Dm644 data/server.js $out/libexec/stremio/server.js
+    install -Dm755 data/stremio.sh $out/bin/stremio
 
-    mkdir -p $out/share/icons/hicolor/scalable/apps
-    cp data/icons/com.stremio.Stremio.svg $out/share/icons/hicolor/scalable/apps/com.stremio.Stremio.svg
-
-    mkdir -p $out/share/stremio
-    cp data/server.js $out/share/stremio/server.js
-
-    mv $out/bin/stremio-linux-shell $out/bin/stremio
+    mv $out/bin/stremio-linux-shell $out/libexec/stremio/stremio
   '';
 
+  # Avoid also wrapping `$out/libexec/stremio/stremio`
+  dontWrapGApps = true;
+
   # Node.js is required to run `server.js`
-  # Add to `gappsWrapperArgs` to avoid two layers of wrapping.
+  # Add to `wrapGApp` arguments to avoid two layers of wrapping.
   preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : "${addDriverRunpath.driverLink}/lib" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
-      --prefix PATH : "${lib.makeBinPath [ nodejs ]}"
-    )
+    wrapGApp $out/bin/stremio \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ addDriverRunpath.driverLink ]}" \
+      --prefix PATH : "${lib.makeBinPath [ nodejs ]}" \
+      --prefix SERVER_PATH : "$out/libexec/stremio/server.js"
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -126,7 +91,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    inherit cef;
     updateScript = gitUpdater { rev-prefix = "v"; };
   };
 
