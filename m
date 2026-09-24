From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pcsc-cyberjack: add udev rules to account for non-root pcscd
Date: Thu, 24 Sep 2026 10:56:15 +0000
Message-ID: <566478.patch.8d21bdb6b8b0@nixpkgs.nixlore.dev>
In-Reply-To: <566478@nixpkgs.nixlore.dev>
References: <566478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566478/commits/8d21bdb6b8b0f5b8c1ff308797b5e96ca8dbe55d
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #565927
Closes #538378
---
 pkgs/by-name/pc/pcsc-cyberjack/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pc/pcsc-cyberjack/package.nix b/pkgs/by-name/pc/pcsc-cyberjack/package.nix
index 0a10bc03b4a2..46a4b405b7e7 100644
--- a/pkgs/by-name/pc/pcsc-cyberjack/package.nix
+++ b/pkgs/by-name/pc/pcsc-cyberjack/package.nix
@@ -13,6 +13,13 @@ let
   suffix = "SP17";
   tarBall = "${version}final.${suffix}";
 
+  # upstream doesn't ship this udev file, but it's necessary for pcscd to be able to open the device,
+  # as we don't run pcscd as root anymore.
+  udevFile = fetchurl {
+    url = "https://src.fedoraproject.org/rpms/pcsc-cyberjack/raw/a32e58b6e3d124a1fc28648b01a0d62013d96aa1/f/libifd-cyberjack6.udev";
+    hash = "sha256-JnPc8xqCcbbriEeCjFCL/nQsXLg47NIuniba7vVtj2Y=";
+  };
+
 in
 stdenv.mkDerivation rec {
   pname = "pcsc-cyberjack";
@@ -47,7 +54,10 @@ stdenv.mkDerivation rec {
     "--bindir=${placeholder "tools"}/bin"
   ];
 
-  postInstall = "make -C tools/cjflash install";
+  postInstall = ''
+    make -C tools/cjflash install
+    install -Dm644 ${udevFile} $out/lib/udev/rules.d/93-cyberjack.rules
+  '';
 
   meta = {
     description = "REINER SCT cyberJack USB chipcard reader user space driver";
