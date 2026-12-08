From: "otoka" <ntrop@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shiori-linux: init at 3.1.0-unstable-2026-12-08
Date: Tue, 08 Dec 2026 12:03:05 +0000
Message-ID: <599211.patch.224699b9191b@nixpkgs.nixlore.dev>
In-Reply-To: <599211@nixpkgs.nixlore.dev>
References: <599211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599211/commits/224699b9191b3af7fd2c805442b1cdcafa58286e
X-GitHub-Login: ntrop6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../normalize-game-path-separators.patch      | 16 ++++
 pkgs/by-name/sh/shiori-linux/package.nix      | 79 +++++++++++++++++++
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/sh/shiori-linux/normalize-game-path-separators.patch
 create mode 100644 pkgs/by-name/sh/shiori-linux/package.nix

diff --git a/pkgs/by-name/sh/shiori-linux/normalize-game-path-separators.patch b/pkgs/by-name/sh/shiori-linux/normalize-game-path-separators.patch
new file mode 100644
index 000000000000..6bf8923afe41
--- /dev/null
+++ b/pkgs/by-name/sh/shiori-linux/normalize-game-path-separators.patch
@@ -0,0 +1,16 @@
+Recognize Windows separators when identifying the parent folder of saved game paths.
+On Linux, Path treats backslashes as ordinary characters, so these paths
+otherwise have no parent folder name.
+
+--- a/src-tauri/src/config.rs
++++ b/src-tauri/src/config.rs
+@@ -140,7 +140,8 @@ fn norm_path(path: &str) -> String {
+ }
+ 
+ fn folder_name(path: &str) -> String {
+-    Path::new(path)
++    let path = path.replace('\\', "/");
++    Path::new(&path)
+         .parent()
+         .and_then(|p| p.file_name())
+         .map(|s| s.to_string_lossy().trim().to_lowercase())
diff --git a/pkgs/by-name/sh/shiori-linux/package.nix b/pkgs/by-name/sh/shiori-linux/package.nix
new file mode 100644
index 000000000000..6984e0478b2a
--- /dev/null
+++ b/pkgs/by-name/sh/shiori-linux/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  aws-lc,
+  cargo-tauri,
+  pkg-config,
+  wrapGAppsHook3,
+  glib-networking,
+  gtk3,
+  libayatana-appindicator,
+  librsvg,
+  libsoup_3,
+  openssl,
+  webkitgtk_4_1,
+  xdotool,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "shiori-linux";
+  version = "3.1.0-unstable-2026-12-08";
+
+  src = fetchFromGitHub {
+    owner = "Pufikas";
+    repo = "shiori_linux";
+    rev = "afdd1ec1a651a51489475aeb37a1e6e76d94a144";
+    hash = "sha256-aXl26ZyLseO1JKIaN7y2m8toyIy9WnLTDs0kdWYIFOs=";
+  };
+
+  patches = [ ./normalize-game-path-separators.patch ];
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoHash = "sha256-SLf/Tj5EqQUSVStcclhfbVkn0QOOkswmJxyULLRnV8M=";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    cargo-tauri.hook
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    aws-lc
+    glib-networking
+    gtk3
+    libayatana-appindicator
+    librsvg
+    libsoup_3
+    openssl
+    webkitgtk_4_1
+    xdotool
+  ];
+
+  runtimeDependencies = [ libayatana-appindicator ];
+
+  __structuredAttrs = true;
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : ${lib.makeBinPath [ xdotool ]}
+    )
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Discord rich presence and reading tracker for visual novels (Linux port)";
+    homepage = "https://github.com/Pufikas/shiori_linux";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ oto ];
+    platforms = lib.platforms.linux;
+    mainProgram = "shiori";
+  };
+})
