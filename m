From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlr-utils: init at 1.6.0
Date: Thu, 30 Jul 2026 16:11:41 +0000
Message-ID: <547441.patch.b947b5773234@nixpkgs.nixlore.dev>
In-Reply-To: <547441@nixpkgs.nixlore.dev>
References: <547441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547441/commits/b947b5773234ccc54b879cb7fe33770dca4ef0d5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlr-utils/package.nix | 70 +++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/wl/wlr-utils/package.nix

diff --git a/pkgs/by-name/wl/wlr-utils/package.nix b/pkgs/by-name/wl/wlr-utils/package.nix
new file mode 100644
index 000000000000..8e1b75d4c7ed
--- /dev/null
+++ b/pkgs/by-name/wl/wlr-utils/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libGL,
+  ffmpeg,
+  leptonica,
+  libgbm,
+  libxkbcommon,
+  pipewire,
+  tesseract,
+  wayland,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wlr-utils";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "sjourdois";
+    repo = "wlr-utils";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2saQkOldMibdioW0Qma6N01VA+dT8+q3fQrPeld6Efw=";
+  };
+
+  cargoHash = "sha256-N/ovlRjg8DcbQUzLT5XPvxmnd0DbEH2uaecTIOyA3pQ=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    ffmpeg
+    leptonica
+    libgbm
+    libxkbcommon
+    pipewire
+    tesseract
+    wayland
+  ];
+
+  postFixup = ''
+    for program in $out/bin/wlr-*; do
+      patchelf --add-needed "${libGL}/lib/libEGL.so.1" $program
+    done
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=stable" ];
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Native Wayland desktop tools for wlroots";
+    homepage = "https://github.com/sjourdois/wlr-utils";
+    changelog = "https://github.com/sjourdois/wlr-utils/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        mit
+      ];
+    maintainers = with lib.maintainers; [ hexa ];
+    platforms = lib.platforms.linux;
+  };
+})
