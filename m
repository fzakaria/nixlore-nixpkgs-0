From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] picolibc: idiomatic meta section
Date: Thu, 09 Jul 2026 12:27:47 +0000
Message-ID: <539970.patch.44017cf474cf@nixpkgs.nixlore.dev>
In-Reply-To: <539970@nixpkgs.nixlore.dev>
References: <539970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539970/commits/44017cf474cf466df89a1eaa8aec1a78b5999f6f
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picolibc/package.nix | 40 +++++++++++++---------------
 1 file changed, 18 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/pi/picolibc/package.nix b/pkgs/by-name/pi/picolibc/package.nix
index b3e2d3f2fd91..c886fd143560 100644
--- a/pkgs/by-name/pi/picolibc/package.nix
+++ b/pkgs/by-name/pi/picolibc/package.nix
@@ -82,26 +82,22 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
     };
   };
 
-  meta =
-    let
-      inherit (lib) licenses maintainers;
-    in
-    {
-      description = "C library designed for embedded 32- and 64- bit systems";
-      longDescription = ''
-        Picolibc is library offering standard C library APIs that targets
-        small embedded systems with limited RAM. Picolibc was formed by blending
-        code from [Newlib](http://sourceware.org/newlib/) and
-        [AVR Libc](https://www.nongnu.org/avr-libc/).
-      '';
-      homepage = "https://keithp.com/picolibc/";
-      changelog = "https://github.com/picolibc/picolibc/releases/tag/${finalAttrs.version}";
-      license = [
-        licenses.bsd2
-        licenses.bsd3
-      ];
-      maintainers = [ ];
-      # https://github.com/picolibc/picolibc/tree/db4d0fe5952d5ecd714781e3212d4086d970735a?tab=readme-ov-file#supported-architectures
-      platforms = lib.platforms.all;
-    };
+  meta = {
+    description = "C library designed for embedded 32- and 64-bit systems";
+    longDescription = ''
+      Picolibc is library offering standard C library APIs that targets small
+      embedded systems with limited RAM. Picolibc was formed by blending code
+      from [Newlib](http://sourceware.org/newlib/) and [AVR
+      Libc](https://www.nongnu.org/avr-libc/).
+    '';
+    homepage = "https://keithp.com/picolibc/";
+    changelog = "https://github.com/picolibc/picolibc/releases/tag/${finalAttrs.version}";
+    license = with lib.licenses; [
+      bsd2
+      bsd3
+    ];
+    maintainers = [ ];
+    # https://github.com/picolibc/picolibc/tree/${finalAttrs.version}?tab=readme-ov-file#supported-architectures
+    platforms = lib.platforms.all;
+  };
 })
