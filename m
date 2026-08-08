From: "spr0u" <204455541+spr0u@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-ide: add pyserial dependency
Date: Sat, 08 Aug 2026 07:04:56 +0000
Message-ID: <550410.patch.055c44e759f3@nixpkgs.nixlore.dev>
In-Reply-To: <550410@nixpkgs.nixlore.dev>
References: <550410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550410/commits/055c44e759f354d160b06dac5c28ca8dd2f2616a
X-GitHub-Login: spr0u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arduino-ide/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
index eedb324cdc63..4485c919065f 100644
--- a/pkgs/by-name/ar/arduino-ide/package.nix
+++ b/pkgs/by-name/ar/arduino-ide/package.nix
@@ -2,6 +2,7 @@
   appimageTools,
   fetchurl,
   lib,
+  python3,
 }:
 
 let
@@ -24,7 +25,12 @@ appimageTools.wrapType2 {
     substituteInPlace $out/share/applications/arduino-ide.desktop --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=arduino-ide %U'
   '';
 
-  extraPkgs = pkgs: [ pkgs.libsecret ];
+  extraPkgs = pkgs: [
+    pkgs.libsecret
+    (python3.withPackages (ps: [
+      ps.pyserial # for esptool
+    ]))
+  ];
 
   meta = {
     description = "Open-source electronics prototyping platform";
