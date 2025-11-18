From: "Rohith S" <rohi.devs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zoho-mail-desktop: init at 1.7.1
Date: Tue, 18 Nov 2025 17:57:59 +0000
Message-ID: <462953.patch.2ffae6915346@nixpkgs.nixlore.dev>
In-Reply-To: <462953@nixpkgs.nixlore.dev>
References: <462953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462953/commits/2ffae69153467c23ae3f850dbac62537fe20bebc
X-GitHub-Login: rohi-devs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoho-mail-desktop/package.nix | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/zo/zoho-mail-desktop/package.nix

diff --git a/pkgs/by-name/zo/zoho-mail-desktop/package.nix b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
new file mode 100644
index 000000000000..71f88170b041
--- /dev/null
+++ b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "zoho-mail-desktop";
+  version = "1.7.1";
+
+  src = fetchurl {
+    url = "https://downloads.zohocdn.com/zmail-desktop/linux/zoho-mail-desktop-lite-x64-v${version}.AppImage";
+    hash = "sha256-KLDJl91vfTdDtUQ5maDuCBU1HJQf4V0VEnplAc4ytZM=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/zoho-mail-desktop.desktop \
+      $out/share/applications/zoho-mail-desktop.desktop
+
+    install -Dm444 ${appimageContents}/usr/share/icons/hicolor/1024x1024/apps/zoho-mail-desktop.png \
+      $out/share/icons/hicolor/1024x1024/apps/zoho-mail-desktop.png
+
+    substituteInPlace $out/share/applications/zoho-mail-desktop.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = {
+    description = "Desktop client for Zoho Mail";
+    homepage = "https://www.zoho.com/mail/desktop/";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ rohi-devs ];
+    mainProgram = "zoho-mail-desktop";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
