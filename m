From: "gruvw" <gruvw.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mornye: init at 5.3.1
Date: Tue, 17 Nov 2026 21:56:45 +0000
Message-ID: <589649.patch.de779d101926@nixpkgs.nixlore.dev>
In-Reply-To: <589649@nixpkgs.nixlore.dev>
References: <589649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589649/commits/de779d1019265d1eb08f50bc9aa43e7d09067a84
X-GitHub-Login: gruvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mornye/package.nix | 76 ++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/mo/mornye/package.nix

diff --git a/pkgs/by-name/mo/mornye/package.nix b/pkgs/by-name/mo/mornye/package.nix
new file mode 100644
index 000000000000..fc282896196c
--- /dev/null
+++ b/pkgs/by-name/mo/mornye/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  appimageTools,
+  makeDesktopItem,
+}:
+
+appimageTools.wrapType2 (finalAttrs: {
+  pname = "mornye";
+  version = "5.3.1";
+
+  desktopItem = makeDesktopItem {
+    name = "mornye";
+    exec = "mornye %U";
+    icon = "mornye";
+    desktopName = "Mornye";
+    comment = "Music player and library manager";
+    categories = [
+      "AudioVideo"
+      "Audio"
+      "Music"
+      "Player"
+    ];
+    mimeTypes = [ "x-scheme-handler/mornye" ];
+    terminal = false;
+    startupNotify = true;
+  };
+
+  src = fetchurl {
+    url = "https://github.com/mornyeapp/Mornye-Desktop/releases/download/v${finalAttrs.version}/Mornye-v${finalAttrs.version}-linux-${stdenv.hostPlatform.uname.processor}.AppImage";
+    hash =
+      {
+        x86_64-linux = "sha256-ep1hRVVxQPNKYfgEUzWmyi9siOCrfUJdn066DtgqeFc=";
+        aarch64-linux = "sha256-Ji5PrL8VNiTJBRe+OX7reB9t5tQBsSvkejoHPx6uD08=";
+      }
+      .${stdenv.hostPlatform.system};
+  };
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      json-glib
+      libepoxy
+      mpv-unwrapped
+      gst_all_1.gst-plugins-base
+      gst_all_1.gst-plugins-good
+      gst_all_1.gst-plugins-bad
+      gst_all_1.gst-libav
+    ];
+
+  extraInstallCommands = ''
+    mkdir -p "$out/share"
+    ln -s "${finalAttrs.desktopItem}/share/applications" "$out/share/"
+
+    icon=$(find ${finalAttrs.contents} -type f -iname '*mornye*.png' -print -quit)
+    if [ -n "$icon" ]; then
+      install -Dm644 "$icon" "$out/share/icons/hicolor/256x256/apps/mornye.png"
+    fi
+  '';
+
+  meta = {
+    description = "Desktop music player and library manager";
+    homepage = "https://desktop.mornye.com";
+    downloadPage = "https://github.com/mornyeapp/Mornye-Desktop/releases";
+    license = lib.licenses.lgpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      gruvw
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "mornye";
+  };
+})
