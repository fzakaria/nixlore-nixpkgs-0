From: "Evan Richter" <evanjrichter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maskromtool: 2024-08-18 -> 2026-07-04
Date: Wed, 08 Jul 2026 20:37:43 +0000
Message-ID: <539713.patch.eb461e4e2cff@nixpkgs.nixlore.dev>
In-Reply-To: <539713@nixpkgs.nixlore.dev>
References: <539713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539713/commits/eb461e4e2cff6f95ae79f13155d6966005d528ca
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maskromtool/package.nix | 27 +++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maskromtool/package.nix b/pkgs/by-name/ma/maskromtool/package.nix
index d3af7bd976d1..66b3e917a201 100644
--- a/pkgs/by-name/ma/maskromtool/package.nix
+++ b/pkgs/by-name/ma/maskromtool/package.nix
@@ -4,37 +4,60 @@
   fetchFromGitHub,
   cmake,
   qt6,
+  yara-x,
+  replxx,
+  readline,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "maskromtool";
-  version = "2024-08-18";
+  version = "2026-07-04";
 
   src = fetchFromGitHub {
     owner = "travisgoodspeed";
     repo = "maskromtool";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-iuCjAAVEKVwJuAgKITwkXGhKau2DVWhFQLPjp28tjIo=";
+    hash = "sha256-QO2s+nGmf0XTq+PRcIqjEeuc6djzQv8TcJjlYYs/X5c=";
+    fetchSubmodules = true;
   };
 
+  postPatch = ''
+    # remove hardcoded PKG_CONFIG_PATH
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'set(ENV{PKG_CONFIG_PATH} "c:/lib/pkgconfig;/usr/local/lib64")' \
+        ""
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
+  ];
+
   buildInputs = [
     qt6.qtbase
     qt6.qtcharts
     qt6.qttools
+    yara-x
+    replxx
+    readline
   ];
 
   nativeBuildInputs = [
     cmake
+    pkg-config
     qt6.wrapQtAppsHook
   ];
 
   meta = {
     description = "CAD tool for extracting bits from Mask ROM photographs";
     homepage = "https://github.com/travisgoodspeed/maskromtool";
+    changelog = "https://github.com/travisgoodspeed/maskromtool/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       beerware
       gpl1Plus
     ];
     maintainers = with lib.maintainers; [ evanrichter ];
+    mainProgram = "maskromtool";
   };
 })
