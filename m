From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] openexrid-unstable: drop
Date: Fri, 28 Aug 2026 18:01:26 +0000
Message-ID: <557460.patch.6cdb57c4596d@nixpkgs.nixlore.dev>
In-Reply-To: <557460@nixpkgs.nixlore.dev>
References: <557460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557460/commits/6cdb57c4596d3734eec9ddb183c8a34d609096b3
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this has a dependency on the old and insecure ilmbase, and maintenance
both nixpkgs and upstream is limited. upstream has some ancient beta
releases of 1.0 but it doesn't look super likely to manifest into
anything.
---
 .../op/openexrid-unstable/openexrid.patch     | 35 ---------
 .../by-name/op/openexrid-unstable/package.nix | 78 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 113 deletions(-)
 delete mode 100644 pkgs/by-name/op/openexrid-unstable/openexrid.patch
 delete mode 100644 pkgs/by-name/op/openexrid-unstable/package.nix

diff --git a/pkgs/by-name/op/openexrid-unstable/openexrid.patch b/pkgs/by-name/op/openexrid-unstable/openexrid.patch
deleted file mode 100644
index bbbf75b575dc..000000000000
--- a/pkgs/by-name/op/openexrid-unstable/openexrid.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/makefile b/makefile
-index 7a92771..31ef664 100644
---- a/makefile
-+++ b/makefile
-@@ -8,8 +8,8 @@ _openexrid:
- _openfx:
- 	make -C openfx
- 
--_test: _openexrid
--	make -C test
-+#_test: _openexrid
-+#	make -C test
- 
- clean:
- 	make -C openfx clean
-diff --git a/makefile.config b/makefile.config
-index 0c6cdfa..0166c4c 100644
---- a/makefile.config
-+++ b/makefile.config
-@@ -4,7 +4,7 @@
- 
- PREFIX ?= ~/openexrid
- 
--OFX_INCLUDE ?= /usr/include/openfx
-+OFX_INCLUDE ?= /usr/include/OpenFX
- EXR_INCLUDE ?= /usr/include/OpenEXR
- EXR_LIB ?= /usr/lib
- RE2_INCLUDE ?= /usr/include
-@@ -13,5 +13,5 @@ RE2_LIB ?= /usr/lib
- VERSION ?= release
- CPPFLAGS += -O3 -Wall -DNDEBUG -fPIC -I $(EXR_INCLUDE) -I $(OFX_INCLUDE) -I $(RE2_INCLUDE) -Dlinux
- LDFLAGS += -L$(EXR_LIB) -L$(RE2_LIB) -L../openexrid/$(VERSION) -lpthread
--LDFLAGS += -Wl,-Bstatic -lopenexrid -lIlmImf -lIlmThread -lIex -lImath -lHalf -lz -lre2 -Wl,-Bdynamic
-+LDFLAGS += -lopenexrid -lIlmImf -lIlmThread -lIex -lImath -lHalf -lz -lre2 -Wl,-Bdynamic
- 
diff --git a/pkgs/by-name/op/openexrid-unstable/package.nix b/pkgs/by-name/op/openexrid-unstable/package.nix
deleted file mode 100644
index ed165fb45a97..000000000000
--- a/pkgs/by-name/op/openexrid-unstable/package.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  re2,
-  openfx,
-  zlib,
-  ilmbase,
-  libGLU,
-  libGL,
-  openexr,
-}:
-
-stdenv.mkDerivation {
-  pname = "openexrid-unstable";
-  version = "2017-09-17";
-
-  src = fetchFromGitHub {
-    owner = "MercenariesEngineering";
-    repo = "openexrid";
-    rev = "bec0081548a096f9bcdd1504970c96264b0fc050";
-    sha256 = "0h4b74lv59p4hhrvrqdmlnchn2i0v5id4kl8xc7j26l9884q0383";
-  };
-
-  outputs = [
-    "dev"
-    "out"
-    "lib"
-  ];
-
-  patches = [ ./openexrid.patch ];
-
-  postPatch = ''
-    substituteInPlace openexrid/makefile \
-        --replace g++ c++
-  '';
-
-  env.NIX_CFLAGS_COMPILE = ''
-    -I${ilmbase.dev}/include/OpenEXR
-    -I${openexr.dev}/include/OpenEXR
-    -I${openfx.dev}/include/OpenFX
-  '';
-
-  buildInputs = [
-    re2
-    openfx
-    zlib
-    ilmbase
-    libGLU
-    libGL
-    openexr
-  ];
-
-  enableParallelBuilding = true;
-
-  buildPhase = ''
-    mkdir openexrid/release
-
-    PREFIX=$out make -C openexrid install
-
-    mkdir $dev;
-    mkdir $lib;
-  '';
-
-  installPhase = ''
-    find $out
-    mv $out/include $dev/
-    mv $out/lib $lib/
-  '';
-
-  meta = {
-    description = "OpenEXR files able to isolate any object of a CG image with a perfect antialiazing";
-    homepage = "https://github.com/MercenariesEngineering/openexrid";
-    maintainers = [ lib.maintainers.guibou ];
-    platforms = lib.platforms.all;
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 190cf95d8eec..b6c48a68a69d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1888,6 +1888,7 @@ mapAliases {
   openconnect_gnutls = throw "'openconnect_gnutls' has been renamed to/replaced by 'openconnect'"; # Converted to throw 2025-10-27
   opendrop = throw "'opendrop' has been removed as it was unmaintained upstream"; # Added 2026-05-24
   openexr_3 = throw "'openexr_3' has been renamed to/replaced by 'openexr'"; # Converted to throw 2025-10-27
+  openexrid-unstable = throw "'openxrid-unstable' has been removed as it had several insecure dependencies and had minimal upstream maintainence"; # Added 2026-08-28
   opengfw = throw "'opengfw' has been removed because the upstream repository was deleted"; # Added 2026-03-16
   openhmd = throw "'openhmd' has been removed due to being unmaintained upstream"; # Added 2025-11-05
   openimageio2 = throw "'openimageio2' has been renamed to/replaced by 'openimageio'"; # Converted to throw 2025-10-27
