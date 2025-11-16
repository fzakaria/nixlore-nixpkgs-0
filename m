From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpsoffice-cn: fix et/wpp/wpspdf failure to launch with no mode configured
Date: Sun, 16 Nov 2025 05:48:34 +0000
Message-ID: <462142.patch.1693402b3eb2@nixpkgs.nixlore.dev>
In-Reply-To: <462142@nixpkgs.nixlore.dev>
References: <462142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462142/commits/1693402b3eb23745391dcfa483cc68b6ff41824e
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* close #459415
---
 pkgs/by-name/wp/wpsoffice-cn/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wp/wpsoffice-cn/package.nix b/pkgs/by-name/wp/wpsoffice-cn/package.nix
index 64a8f6cb7483..f938a09527ad 100644
--- a/pkgs/by-name/wp/wpsoffice-cn/package.nix
+++ b/pkgs/by-name/wp/wpsoffice-cn/package.nix
@@ -139,6 +139,11 @@ stdenv.mkDerivation {
     # libmysqlclient dependency
     patchelf --replace-needed libmysqlclient.so.18 libmysqlclient.so $out/opt/kingsoft/wps-office/office6/libFontWatermark.so
     patchelf --add-rpath ${libmysqlclient}/lib/mariadb $out/opt/kingsoft/wps-office/office6/libFontWatermark.so
+    # fix et/wpp/wpspdf failure to launch with no mode configured
+    for i in $out/bin/*; do
+      substituteInPlace $i \
+        --replace-fail '[ $haveConf -eq 1 ] &&' '[ ! $currentMode ] ||'
+    done
   '';
 
   passthru.updateScript = ./update.sh;
