From: "adam-tj" <adamplusplus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] steam-art-manager: init at 3.12.1
Date: Sat, 17 Jan 2026 03:47:16 +0000
Message-ID: <480905.patch.a2a741af6810@nixpkgs.nixlore.dev>
In-Reply-To: <480905@nixpkgs.nixlore.dev>
References: <480905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480905/commits/a2a741af68107b6a099bb9dd1e99421b5ba20172
X-GitHub-Login: adam-tj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-art-manager/package.nix | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/st/steam-art-manager/package.nix

diff --git a/pkgs/by-name/st/steam-art-manager/package.nix b/pkgs/by-name/st/steam-art-manager/package.nix
new file mode 100644
index 000000000000..ef4318bac5fc
--- /dev/null
+++ b/pkgs/by-name/st/steam-art-manager/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+}:
+
+let
+  pname = "steam-art-manager";
+  version = "3.12.1";
+  src = fetchurl {
+    url = "https://github.com/Tormak9970/Steam-Art-Manager/releases/download/v${version}/steam-art-manager.AppImage";
+    hash = "sha256-eH2Adl0+i+8I7+hPUyCGHzrm7xW34D7MdVex5Yi7pfI=";
+  };
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D "${appimageContents}/usr/share/applications/Steam Art Manager.desktop" $out/share/applications/steam-art-manager.desktop
+    install -m 444 -D "${appimageContents}/Steam Art Manager.png" $out/share/icons/hicolor/512x512/apps/steam-art-manager.png
+    substituteInPlace $out/share/applications/steam-art-manager.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}' \
+      --replace 'Icon=Steam Art Manager' 'Icon=steam-art-manager'
+  '';
+
+  meta = with lib; {
+    description = "A tool to manage and change Steam library artwork";
+    homepage = "https://github.com/Tormak9970/Steam-Art-Manager";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ adam-tj ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "steam-art-manager";
+  };
+}
