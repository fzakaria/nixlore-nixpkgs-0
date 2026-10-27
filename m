From: "Atlas Yu" <pseudoc@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ipu7x-camera-hal: 20260629_1 -> 20260926_1900_40
Date: Tue, 27 Oct 2026 20:47:04 +0000
Message-ID: <579785.patch.4e04f213d503@nixpkgs.nixlore.dev>
In-Reply-To: <579785@nixpkgs.nixlore.dev>
References: <579785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579785/commits/4e04f213d5036b3943949f7a70191f3153ab2a00
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipu7x-camera-hal/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipu7x-camera-hal/package.nix b/pkgs/by-name/ip/ipu7x-camera-hal/package.nix
index b17ca4492245..e03b9b42f09a 100644
--- a/pkgs/by-name/ip/ipu7x-camera-hal/package.nix
+++ b/pkgs/by-name/ip/ipu7x-camera-hal/package.nix
@@ -30,13 +30,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "${ipuVersion}-camera-hal";
-  version = "20260629_1";
+  version = "20260926_1900_40";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "ipu7-camera-hal";
     rev = finalAttrs.version;
-    hash = "sha256-uiVPQBMHUBP9ZFzX0QMimIpgbmvm7JLTkD588V07iGw=";
+    hash = "sha256-jRddiZoymphPc249SMnUYm+GZeakbklpkFLxGog04fg=";
   };
 
   __structuredAttrs = true;
@@ -74,9 +74,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    # Keep optional sensor images under the install prefix, not /boot.
     substituteInPlace CMakeLists.txt \
       --replace-fail 'set (CMAKE_CXX_STANDARD 11)' \
-                     'set (CMAKE_CXX_STANDARD 17)'
+                     'set (CMAKE_CXX_STANDARD 17)' \
+      --replace-fail 'DESTINATION /boot' \
+                     'DESTINATION share/ipu7/boot'
     substituteInPlace src/platformdata/JsonParserBase.h \
       --replace-fail '<jsoncpp/json/json.h>' '<json/json.h>'
   '';
