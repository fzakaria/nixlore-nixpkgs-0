From: "Athan Clark" <athan.clark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openchronology-desktop: init at 0.27.0
Date: Thu, 12 Nov 2026 06:01:44 +0000
Message-ID: <587041.patch.7d22a40781bd@nixpkgs.nixlore.dev>
In-Reply-To: <587041@nixpkgs.nixlore.dev>
References: <587041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587041/commits/7d22a40781bd2c13286c8bb8e8a513e2d7e92ca7
X-GitHub-Login: athanclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../op/openchronology-desktop/package.nix     | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/op/openchronology-desktop/package.nix

diff --git a/pkgs/by-name/op/openchronology-desktop/package.nix b/pkgs/by-name/op/openchronology-desktop/package.nix
new file mode 100644
index 000000000000..af2ecb092ee8
--- /dev/null
+++ b/pkgs/by-name/op/openchronology-desktop/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  rustPlatform,
+  openchronology-server,
+  cargo-tauri,
+  nodejs_24,
+  npmHooks,
+  pkg-config,
+  cmake,
+  wrapGAppsHook3,
+  webkitgtk_4_1,
+  gtk3,
+  libsoup_3,
+  glib-networking,
+  openssl,
+  sqlite,
+  gmp,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "openchronology-desktop";
+  # The same release as the server: one source and one npm lockfile.
+  inherit (openchronology-server) version src npmDeps;
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = "src-tauri";
+  cargoHash = "sha256-HfwRHBDrBKTKSeAMgzjufwWxhYSdXmn0d707JvE05KA=";
+
+  # Install scripts would download what the lockfile already provides.
+  npmFlags = [ "--ignore-scripts" ];
+  # npm adds the vendored rational-ordered-map tarball (a file: dependency) to its cache.
+  makeCacheWritable = true;
+  # The native store's build script runs CMake itself.
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs_24
+    npmHooks.npmConfigHook
+    pkg-config
+    cmake
+    wrapGAppsHook3
+  ];
+  buildInputs = [
+    webkitgtk_4_1
+    gtk3
+    libsoup_3
+    glib-networking
+    openssl
+    sqlite
+    gmp
+  ];
+
+  # The app's tests need a display; upstream's CI runs them.
+  doCheck = false;
+
+  meta = {
+    description = "Desktop editor for OpenChronology timelines, with exact times";
+    homepage = "https://github.com/openchronology/timeline-app";
+    changelog = "https://github.com/openchronology/timeline-app/releases/tag/v${openchronology-server.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ athanclark ];
+    mainProgram = "openchronology-desktop";
+    platforms = lib.platforms.linux;
+  };
+}
