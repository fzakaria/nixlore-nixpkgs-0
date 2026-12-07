From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/security-wrappers: pass linuxHeaders via -I instead of buildInputs
Date: Mon, 07 Dec 2026 03:40:48 +0000
Message-ID: <598581.patch.e95c23e646e7@nixpkgs.nixlore.dev>
In-Reply-To: <598581@nixpkgs.nixlore.dev>
References: <598581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598581/commits/e95c23e646e76b3fc6cd76747f3750fcd236f2e4
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/wrappers/wrapper.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
index 1d809ab6c9da..648ef6805abf 100644
--- a/nixos/modules/security/wrappers/wrapper.nix
+++ b/nixos/modules/security/wrappers/wrapper.nix
@@ -9,7 +9,6 @@
 # $ nix-build -E 'with import <nixpkgs> {}; pkgs.callPackage ./wrapper.nix { sourceProg = "${pkgs.hello}/bin/hello"; debug = true; }'
 stdenv.mkDerivation {
   name = "security-wrapper-${baseNameOf sourceProg}";
-  buildInputs = [ linuxHeaders ];
   dontUnpack = true;
   CFLAGS = [
     ''-DSOURCE_PROG="${sourceProg}"''
@@ -30,6 +29,6 @@ stdenv.mkDerivation {
   dontStrip = debug;
   installPhase = ''
     mkdir -p $out/bin
-    $CC $CFLAGS ${./wrapper.c} -I${unsecvars} -o $out/bin/security-wrapper
+    $CC $CFLAGS ${./wrapper.c} -I${unsecvars} -I${linuxHeaders}/include -o $out/bin/security-wrapper
   '';
 }
