From: "mkdir700" <mkdir700@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uniclipboard: init at 0.16.0
Date: Mon, 29 Jun 2026 14:49:08 +0000
Message-ID: <536692.patch.65d1954110ef@nixpkgs.nixlore.dev>
In-Reply-To: <536692@nixpkgs.nixlore.dev>
References: <536692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536692/commits/65d1954110efa45b3b871ecfbbb54c5df3ab01fb
X-GitHub-Login: mkdir700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/un/uniclipboard/package.nix | 54 ++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/un/uniclipboard/package.nix

diff --git a/pkgs/by-name/un/uniclipboard/package.nix b/pkgs/by-name/un/uniclipboard/package.nix
new file mode 100644
index 000000000000..57c4943f8bb6
--- /dev/null
+++ b/pkgs/by-name/un/uniclipboard/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  makeWrapper,
+}:
+
+let
+  pname = "uniclipboard";
+  version = "0.16.0";
+
+  src = fetchurl {
+    url = "https://github.com/UniClipboard/UniClipboard/releases/download/v${version}/UniClipboard_${version}_amd64.AppImage";
+    hash = "sha256-QGWxY93KtEkTkIYS+xawDTc79DEM3VKBly2pHu2lpOo=";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands = ''
+    wrapProgram $out/bin/uniclipboard \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+
+    install -Dm444 ${appimageContents}/usr/share/applications/UniClipboard.desktop \
+      $out/share/applications/uniclipboard.desktop
+    substituteInPlace $out/share/applications/uniclipboard.desktop \
+      --replace-fail 'Comment=一个剪切板同步工具' 'Comment=Encrypted peer-to-peer clipboard sync'
+    cp -r ${appimageContents}/usr/share/icons $out/share/icons
+  '';
+
+  extraPkgs = pkgs: with pkgs; [ ];
+
+  meta = {
+    description = "Encrypted peer-to-peer clipboard sync between your devices";
+    longDescription = ''
+      UniClipboard syncs your clipboard securely across your devices on the local
+      network. End-to-end encrypted and powered by iroh QUIC, with direct
+      peer-to-peer sync of text, images, and files.
+    '';
+    homepage = "https://uniclipboard.app";
+    downloadPage = "https://github.com/UniClipboard/UniClipboard/releases";
+    license = lib.licenses.agpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ mkdir700 ];
+    mainProgram = "uniclipboard";
+    platforms = [ "x86_64-linux" ];
+  };
+}
