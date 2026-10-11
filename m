From: "dmfrpro" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rkflashtool: 6.1 -> 0-unstable-2025-09-30
Date: Sun, 11 Oct 2026 02:46:19 +0000
Message-ID: <572669.patch.f0f14280267d@nixpkgs.nixlore.dev>
In-Reply-To: <572669@nixpkgs.nixlore.dev>
References: <572669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572669/commits/f0f14280267d1c9568f09b2b1eb919075ffb92b8
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to the actively maintained linux-rockchip fork, which adds
support for RK3308, RK3328, RK3528, RK3566/RK3568, RK3588 and RV1106
on top of the stale SourceForge 6.1 snapshot. Also install udev rules
for Rockchip USB devices.
---
 pkgs/by-name/rk/rkflashtool/package.nix | 43 +++++++++++++++++--------
 1 file changed, 30 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/rk/rkflashtool/package.nix b/pkgs/by-name/rk/rkflashtool/package.nix
index bf9be948e95d..ac9cebe6a4ba 100644
--- a/pkgs/by-name/rk/rkflashtool/package.nix
+++ b/pkgs/by-name/rk/rkflashtool/package.nix
@@ -1,43 +1,60 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  coreutils,
   libusb1,
+  makeWrapper,
   pkg-config,
+  udevCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rkflashtool";
-  version = "6.1";
+  version = "0-unstable-2025-09-30";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/rkflashtool/rkflashtool-${finalAttrs.version}-src.tar.bz2";
-    hash = "sha256-K8DsWAyqeQsK7mNDiKkRCkKbr0uT/yxPzj2atYP1Ezk=";
+  src = fetchFromGitHub {
+    owner = "linux-rockchip";
+    repo = "rkflashtool";
+    rev = "fc2181c577ef3fb1e821818dfd07e0dac0575b74";
+    hash = "sha256-uXjMK07dIa/LUbaokLViJXQHkthGjpdXQLQEYN2v6VE=";
   };
 
   postPatch = ''
-    # Fix cross compilation
     substituteInPlace Makefile \
       --replace-fail "pkg-config" "$PKG_CONFIG"
   '';
 
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+    udevCheckHook
+  ];
+
   buildInputs = [ libusb1 ];
-  nativeBuildInputs = [ pkg-config ];
 
   makeFlags = [
     "CROSSPREFIX=${stdenv.cc.targetPrefix}"
+    "PREFIX=${placeholder "out"}"
   ];
 
-  installPhase = ''
-    mkdir -p $out/bin
-    cp rkunpack rkcrc rkflashtool rkparameters rkparametersblock rkunsign rkmisc $out/bin
+  postInstall = ''
+    echo 'SUBSYSTEM=="usb", ATTR{idVendor}=="2207", MODE="0666"' > 51-rockchip.rules
+    install -Dm444 51-rockchip.rules -t $out/lib/udev/rules.d
+
+    for f in rkunsign rkparametersblock rkmisc rkpad rkparameters; do
+      wrapProgram $out/bin/$f \
+        --prefix PATH : ${lib.makeBinPath [ coreutils ]} \
+        --prefix PATH : $out/bin
+    done
   '';
 
   meta = {
-    homepage = "https://sourceforge.net/projects/rkflashtool/";
     description = "Tools for flashing Rockchip devices";
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
+    homepage = "https://github.com/linux-rockchip/rkflashtool";
     license = lib.licenses.bsd2;
+    mainProgram = "rkflashtool";
+    maintainers = with lib.maintainers; [ dmfrpro ];
+    platforms = lib.platforms.linux;
   };
 })
