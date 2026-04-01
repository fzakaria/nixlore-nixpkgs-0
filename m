From: "jiriks74" <jiri@stefka.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sone: Init at `0.14.1`
Date: Wed, 01 Apr 2026 11:02:24 +0000
Message-ID: <505662.patch.6cb9a23bfef3@nixpkgs.nixlore.dev>
In-Reply-To: <505662@nixpkgs.nixlore.dev>
References: <505662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505662/commits/6cb9a23bfef33d32be216674b5af97625e63123e
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sone/package.nix | 87 ++++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/so/sone/package.nix

diff --git a/pkgs/by-name/so/sone/package.nix b/pkgs/by-name/so/sone/package.nix
new file mode 100644
index 000000000000..2225fe0dfc8e
--- /dev/null
+++ b/pkgs/by-name/so/sone/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  fetchNpmDeps,
+  cargo-tauri,
+  nodejs,
+  npmHooks,
+  alsa-lib,
+  glib-networking,
+  openssl,
+  pkg-config,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+  gtk3,
+  libayatana-appindicator,
+  librsvg,
+  gst_all_1,
+  libsecret,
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
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-EOmoryKKWCttpOpIAOpdIz7yOA5hm/Hg1WFbcXWr5tc=";
+  };
+
+  cargoHash = "sha256-zsEO/YnipPNm7TSWcM3tQ+oOF8M5VK5BiUMhsvPcGwQ=";
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+
+    nodejs
+    npmHooks.npmConfigHook
+
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    glib-networking
+    openssl
+    webkitgtk_4_1
+    gtk3
+    libayatana-appindicator
+    librsvg
+
+    # Video/Audio data composition framework tools like "gst-inspect", "gst-launch" ...
+    gst_all_1.gstreamer
+    # Common plugins like "filesrc" to combine within e.g. gst-launch
+    gst_all_1.gst-plugins-base
+    # Specialized plugins separated by quality
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    # Plugins to reuse ffmpeg to play almost every video format
+    gst_all_1.gst-libav
+    # Support the Video Audio (Hardware) Acceleration API
+    gst_all_1.gst-vaapi
+
+    libsecret
+  ];
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  meta = {
+    description = "Native community TIDAL desktop client for Linux supporting bit-perfect lossless audio up to 24-bit/192kHz via exclusive ALSA.";
+    homepage = "https://github.com/lullabyX/sone";
+    license = lib.licenses.gpl3;
+    mainProgram = "sone";
+    maintainers = with lib.maintainers; [ jiriks74 ];
+  };
+})
