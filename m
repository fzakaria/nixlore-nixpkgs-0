From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] influxdb: use structuredAttrs instead of passAsFile
Date: Tue, 10 Mar 2026 10:32:09 +0000
Message-ID: <498504.patch.01e0d141f0bb@nixpkgs.nixlore.dev>
In-Reply-To: <498504@nixpkgs.nixlore.dev>
References: <498504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498504/commits/01e0d141f0bb41200e00930768c52e30085b6882
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/influxdb/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/influxdb/package.nix b/pkgs/by-name/in/influxdb/package.nix
index 01ffe864b954..39dc91028bde 100644
--- a/pkgs/by-name/in/influxdb/package.nix
+++ b/pkgs/by-name/in/influxdb/package.nix
@@ -44,16 +44,18 @@ let
       Cflags: -I/out/include
       Libs: -L/out/lib -lflux -lpthread
     '';
-    passAsFile = [ "pkgcfg" ];
     postInstall = ''
       mkdir -p $out/include $out/pkgconfig
       cp -r $NIX_BUILD_TOP/source/libflux/include/influxdata $out/include
-      substitute $pkgcfgPath $out/pkgconfig/flux.pc \
+      printf "%s" "$pkgcfg" > $out/pkgconfig/flux.pc
+      substituteInPlace $out/pkgconfig/flux.pc \
         --replace-fail /out $out
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       install_name_tool -id $out/lib/libflux.dylib $out/lib/libflux.dylib
     '';
+
+    __structuredAttrs = true;
   };
 in
 buildGoModule rec {
