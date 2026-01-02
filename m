From: "mackb" <mackbinns@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dfu-programmer: 0.7.2 -> 1.1.0
Date: Fri, 02 Jan 2026 21:30:37 +0000
Message-ID: <476376.patch.2772a883a964@nixpkgs.nixlore.dev>
In-Reply-To: <476376@nixpkgs.nixlore.dev>
References: <476376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476376/commits/2772a883a96441ae80067cfe948a945d197e5dc3
X-GitHub-Login: mbinns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes migration to GCC 15 and the gnu23 reserved words errors
https://github.com/NixOS/nixpkgs/issues/475479
---
 pkgs/by-name/df/dfu-programmer/package.nix | 48 ++++++++++++++++------
 1 file changed, 35 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/df/dfu-programmer/package.nix b/pkgs/by-name/df/dfu-programmer/package.nix
index 404804530ea1..c9ef940dca54 100644
--- a/pkgs/by-name/df/dfu-programmer/package.nix
+++ b/pkgs/by-name/df/dfu-programmer/package.nix
@@ -1,29 +1,51 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  libusb-compat-0_1,
+  fetchFromGitHub,
+  autoreconfHook,
+  libusb1,
+  nix-update-script,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dfu-programmer";
-  version = "0.7.2";
+  version = "1.1.0";
 
-  buildInputs = [ libusb-compat-0_1 ];
-
-  src = fetchurl {
-    url = "mirror://sourceforge/dfu-programmer/${pname}-${version}.tar.gz";
-    sha256 = "15gr99y1z9vbvhrkd25zqhnzhg6zjmaam3vfjzf2mazd39mx7d0x";
+  src = fetchFromGitHub {
+    owner = "dfu-programmer";
+    repo = "dfu-programmer";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-YhiBD8rpzEVVaP3Rdfq74lhZ0Mu7OEbrMsM3fBL1Kvk";
   };
 
-  configureFlags = [ "--disable-libusb_1_0" ];
+  buildInputs = [
+    libusb1
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  # No build configured in source, automake requires ChangeLog to exist
+  preAutoreconf = ''
+    touch ChangeLog
+  '';
+
+  postPatch = ''
+    patchShebangs --build bootstrap.sh
+    patchShebangs --build update-bash-completion.sh
+  '';
 
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     license = lib.licenses.gpl2;
     description = "Device Firmware Update based USB programmer for Atmel chips with a USB bootloader";
     mainProgram = "dfu-programmer";
-    homepage = "http://dfu-programmer.sourceforge.net/";
+    homepage = "https://github.com/dfu-programmer/dfu-programmer";
+    maintainers = with lib.maintainers; [
+      mbinns
+      cybardev
+    ];
     platforms = lib.platforms.unix;
   };
-}
+})
