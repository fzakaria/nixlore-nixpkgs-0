From: "FrdrCkII" <FrdrCKII@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] sjmcl: init
Date: Sat, 14 Mar 2026 07:05:02 +0000
Message-ID: <499766.patch.3014c15ef596@nixpkgs.nixlore.dev>
In-Reply-To: <499766@nixpkgs.nixlore.dev>
References: <499766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499766/commits/3014c15ef5965ce18c7ddfa224a118d4e9fa366f
X-GitHub-Login: FrdrCkII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sj/sjmcl-unwrapped/package.nix | 71 +++++++++++++++++++++
 pkgs/by-name/sj/sjmcl/package.nix           | 46 +++++++++++++
 2 files changed, 117 insertions(+)
 create mode 100644 pkgs/by-name/sj/sjmcl-unwrapped/package.nix
 create mode 100644 pkgs/by-name/sj/sjmcl/package.nix

diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
new file mode 100644
index 000000000000..085c9e91b7cc
--- /dev/null
+++ b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs,
+  npmHooks,
+  cargo-tauri,
+  wrapGAppsHook4,
+  pkg-config,
+  openssl,
+  cairo,
+  gdk-pixbuf,
+  glib-networking,
+  gtk3,
+  libsoup_3,
+  pango,
+  webkitgtk_4_1,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sjmcl-unwrapped";
+  version = "0.8.3";
+
+  src = fetchFromGitHub {
+    owner = "UNIkeEN";
+    repo = "SJMCL";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w+/qr+jndkyfjKyCaVPQnarUROahD7xEWY06nlc4jZM=";
+  };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  cargoLock.lockFile = "${finalAttrs.src}/${finalAttrs.cargoRoot}/Cargo.lock";
+  tauriBundleType = "deb";
+  doCheck = false;
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-bOlKbuhyFifjnSB7eeVXAT0aVC8Vxp7DiR7D8vJE8LU=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    cargo-tauri.hook
+    wrapGAppsHook4
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    cairo
+    gdk-pixbuf
+    glib-networking
+    gtk3
+    libsoup_3
+    pango
+    webkitgtk_4_1
+  ];
+
+  meta = {
+    description = "A Minecraft launcher from @SJMC-Dev";
+    homepage = "https://github.com/UNIkeEN/SJMCL";
+    changelog = "https://github.com/UNIkeEN/SJMCL/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ FrdrCkII ];
+    mainProgram = "SJMCL";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix
new file mode 100644
index 000000000000..46cde3db3395
--- /dev/null
+++ b/pkgs/by-name/sj/sjmcl/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  symlinkJoin,
+  makeWrapper,
+  sjmcl-unwrapped,
+  desktop-file-utils,
+  hicolor-icon-theme,
+  jdks ? [ jdk ],
+  jdk,
+}:
+let
+  sjmcl' = sjmcl-unwrapped;
+in
+symlinkJoin {
+  pname = "sjmcl";
+  inherit (sjmcl') version;
+
+  paths = [
+    sjmcl'
+    hicolor-icon-theme
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    desktop-file-utils
+    hicolor-icon-theme
+  ];
+
+  postBuild = ''
+    wrapProgram $out/bin/SJMCL \
+      --prefix PATH : "${lib.makeBinPath ([ desktop-file-utils ] ++ jdks)}"
+  '';
+
+  meta = {
+    inherit (sjmcl'.meta)
+      description
+      longDescription
+      homepage
+      changelog
+      license
+      maintainers
+      mainProgram
+      platforms
+      ;
+  };
+}
