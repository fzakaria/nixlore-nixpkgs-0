From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpi-imager: remove `qt_add_lupdate` to fix build
Date: Mon, 10 Nov 2025 18:25:12 +0000
Message-ID: <460416.patch.ea078218ae02@nixpkgs.nixlore.dev>
In-Reply-To: <460416@nixpkgs.nixlore.dev>
References: <460416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460416/commits/ea078218ae027f7af807244bca4c64341adeb425
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpi-imager/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
index d502c1ec40f1..0689571f737e 100644
--- a/pkgs/by-name/rp/rpi-imager/package.nix
+++ b/pkgs/by-name/rp/rpi-imager/package.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace debian/org.raspberrypi.rpi-imager.desktop \
       --replace-fail "/usr/bin/" ""
+
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail 'qt_add_lupdate(TS_FILES ''${TRANSLATIONS} SOURCE_TARGETS ''${PROJECT_NAME} OPTIONS -no-obsolete -locations none)' ""
   '';
 
   preConfigure = ''
