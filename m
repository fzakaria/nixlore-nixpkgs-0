From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpi-imager: remove `qt_add_lupdate` to fix build
Date: Thu, 13 Nov 2025 12:58:50 +0000
Message-ID: <461239.patch.ad57eb92558d@nixpkgs.nixlore.dev>
In-Reply-To: <461239@nixpkgs.nixlore.dev>
References: <461239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461239/commits/ad57eb92558dc5eb21f2f0804e6809eec49da6ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ea078218ae027f7af807244bca4c64341adeb425)
---
 pkgs/by-name/rp/rpi-imager/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
index 502cf9c20116..23a54ef39bd5 100644
--- a/pkgs/by-name/rp/rpi-imager/package.nix
+++ b/pkgs/by-name/rp/rpi-imager/package.nix
@@ -40,6 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace ../debian/org.raspberrypi.rpi-imager.desktop \
       --replace-fail "/usr/bin/" ""
+
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail 'qt_add_lupdate(TS_FILES ''${TRANSLATIONS} SOURCE_TARGETS ''${PROJECT_NAME} OPTIONS -no-obsolete -locations none)' ""
   '';
 
   nativeBuildInputs = [
