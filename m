From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:32 +0000
Message-ID: <435551.patch.7042508ac83a@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/7042508ac83ae2d2c1d727fee593353a69f0e217
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-make-gcc/package.nix | 26 ++------------------
 1 file changed, 2 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-make-gcc/package.nix b/pkgs/by-name/gn/gnustep-make-gcc/package.nix
index ccaf4a598a52..e17fe0d4d86a 100644
--- a/pkgs/by-name/gn/gnustep-make-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-make-gcc/package.nix
@@ -4,37 +4,15 @@
   fetchurl,
   gnustep-libobjc,
   which,
+  gnustep-make
 }:
 
 gobjcStdenv.mkDerivation (finalAttrs: {
+  inherit (gnustep-make) version src configureFlags preConfigure makeFlags propagatedBuildInputs patches setupHook;
   pname = "gnustep-make-gcc";
-  version = "2.9.3";
-
-  src = fetchurl {
-    url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-make-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-k8oyC3BieevKU3YNqJ1MPyu8VH9HI5ZxQKNDRtnwTCQ=";
-  };
-
-  configureFlags = [
-    "--with-layout=fhs-system"
-    "--disable-install-p"
-  ];
-
-  preConfigure = ''
-    configureFlags="$configureFlags --with-config-file=$out/etc/GNUstep/GNUstep.conf"
-  '';
-
-  makeFlags = [
-    "GNUSTEP_INSTALLATION_DOMAIN=SYSTEM"
-  ];
-
-  buildInputs = [ gnustep-libobjc ];
 
   propagatedBuildInputs = [ which ];
 
-  patches = [ ../gnustep-make/fixup-paths.patch ];
-  setupHook = ../gnustep-make/setup-hook.sh;
-
   meta = {
     changelog = "https://github.com/gnustep/tools-make/releases/tag/make-${
       builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
