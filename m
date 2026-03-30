From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sone: init at 0.14.1
Date: Mon, 30 Mar 2026 11:24:54 +0000
Message-ID: <504965.patch.bf2329ea0272@nixpkgs.nixlore.dev>
In-Reply-To: <504965@nixpkgs.nixlore.dev>
References: <504965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504965/commits/bf2329ea02728323866a1f59dcbe5edabd5a1c14
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sone/package.nix | 80 ++++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/so/sone/package.nix

diff --git a/pkgs/by-name/so/sone/package.nix b/pkgs/by-name/so/sone/package.nix
new file mode 100644
index 000000000000..f0b13accff4b
--- /dev/null
+++ b/pkgs/by-name/so/sone/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+  rustPlatform,
+  wrapGAppsHook3,
+  alsa-lib,
+  cargo-tauri,
+  dbus,
+  glib-networking,
+  gst_all_1,
+  gtk3,
+  librsvg,
+  libsecret,
+  nix-update-script,
+  nodejs,
+  openssl,
+  pkg-config,
+  webkitgtk_4_1,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sone";
+  version = "0.14.1";
+
+  src = fetchFromGitHub {
+    owner = "lullabyX";
+    repo = "sone";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8vdpEjo2UP3vh/PL8+lhLPDfuHeI9kI2/AQvVsWlR1w=";
+  };
+
+  cargoHash = "sha256-zsEO/YnipPNm7TSWcM3tQ+oOF8M5VK5BiUMhsvPcGwQ=";
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-npm-deps-${finalAttrs.version}";
+    inherit (finalAttrs) src;
+    hash = "sha256-EOmoryKKWCttpOpIAOpdIz7yOA5hm/Hg1WFbcXWr5tc=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    dbus
+    glib-networking
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gstreamer
+    gtk3
+    librsvg
+    libsecret
+    openssl
+    webkitgtk_4_1
+  ];
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Native Linux desktop client for TIDAL";
+    homepage = "https://github.com/lullabyX/sone";
+    changelog = "https://github.com/lullabyX/sone/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ andresilva ];
+    mainProgram = "sone";
+    platforms = lib.platforms.linux;
+  };
+})
