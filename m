From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sdr-j-fm: make upstream's dlopen work
Date: Fri, 03 Oct 2025 19:46:51 +0000
Message-ID: <448315.patch.3a633edf3184@nixpkgs.nixlore.dev>
In-Reply-To: <448315@nixpkgs.nixlore.dev>
References: <448315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448315/commits/3a633edf3184e0980dcf6be79435bb37f4fc6e51
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdr-j-fm/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/sd/sdr-j-fm/package.nix b/pkgs/by-name/sd/sdr-j-fm/package.nix
index fc77a4c2c1b4..cc588fdff082 100644
--- a/pkgs/by-name/sd/sdr-j-fm/package.nix
+++ b/pkgs/by-name/sd/sdr-j-fm/package.nix
@@ -12,6 +12,11 @@
   libusb1,
   libsndfile,
   featuresOverride ? { },
+  airspy,
+  hackrf,
+  libiio,
+  limesuite,
+  rtl-sdr,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,12 +66,25 @@ stdenv.mkDerivation (finalAttrs: {
       # but they don't actually make a difference.
     }
     // featuresOverride;
+    runtimeDependencies = [
+      airspy
+      hackrf
+      libiio
+      limesuite
+      rtl-sdr
+    ];
   };
 
   postInstall = ''
     # Weird default of upstream
     mv $out/linux-bin $out/bin
     mv $out/bin/fmreceiver{-3.15,}
+
+    # Ideally, upstream's cmake files should link these libraries to the
+    # executable, but it'd require a bit of work. See:
+    # https://github.com/JvanKatwijk/sdr-j-fm/issues/27
+    wrapProgram $out/bin/fmreceiver \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.finalPackage.passthru.runtimeDependencies}
   '';
 
   meta = {
