From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] applgrid: remove
Date: Tue, 23 Dec 2025 18:47:35 +0000
Message-ID: <473642.patch.27db79603897@nixpkgs.nixlore.dev>
In-Reply-To: <473642@nixpkgs.nixlore.dev>
References: <473642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473642/commits/27db79603897e260dfb3134cba938c7b75399076
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/applgrid/package.nix | 63 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/ap/applgrid/package.nix

diff --git a/pkgs/by-name/ap/applgrid/package.nix b/pkgs/by-name/ap/applgrid/package.nix
deleted file mode 100644
index 8df1430559d4..000000000000
--- a/pkgs/by-name/ap/applgrid/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gfortran,
-  hoppet,
-  lhapdf,
-  root,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "applgrid";
-  version = "1.6.27";
-
-  src = fetchurl {
-    url = "https://www.hepforge.org/archive/applgrid/${pname}-${version}.tgz";
-    hash = "sha256-h+ZNGj33FIwg4fOCyfGJrUKM2vDDQl76JcLhtboAOtc=";
-  };
-
-  postPatch = ''
-    sed -i appl_grid/serialise_base.h -e '1i#include <cstdint>'
-  '';
-
-  nativeBuildInputs = [ gfortran ];
-
-  # For some reason zlib was only needed after bump to gfortran8
-  buildInputs = [
-    hoppet
-    lhapdf
-    root
-    zlib
-  ];
-
-  preConfigure = ''
-    substituteInPlace src/Makefile.in \
-      --replace-fail "-L\$(subst /libgfortran.a, ,\$(FRTLIB) )" "-L${gfortran.cc.lib}/lib"
-  ''
-  + (lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace src/Makefile.in \
-      --replace-fail "gfortran -print-file-name=libgfortran.a" "gfortran -print-file-name=libgfortran.dylib" \
-      --replace-fail 'libfAPPLgrid_la_LIBADD =' 'libfAPPLgrid_la_LIBADD = $(FRTLLIB)' \
-      --replace-fail '$(CXXLINK) -rpath $(libdir) $(libfAPPLgrid_la_OBJECTS) $(libfAPPLgrid_la_LIBADD) $(LIBS)' \
-                     '$(CXXLINK) -rpath $(libdir) $(libfAPPLgrid_la_OBJECTS) $(libfAPPLgrid_la_LIBADD) $(LIBS) -Wl,-undefined,dynamic_lookup'
-  '');
-
-  enableParallelBuilding = false; # broken
-
-  # Install private headers required by APFELgrid
-  postInstall = ''
-    for header in src/*.h; do
-      install -Dm644 "$header" "$out"/include/appl_grid/"`basename $header`"
-    done
-  '';
-
-  meta = {
-    description = "Fast and flexible way to reproduce the results of full NLO calculations with any input parton distribution set in only a few milliseconds rather than the weeks normally required to gain adequate statistics";
-    license = lib.licenses.gpl3;
-    homepage = "http://applgrid.hepforge.org";
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ veprbl ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index de81f543645c..d3f3f4e3f35e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -307,6 +307,7 @@ mapAliases {
   apple-sdk_11 = throw "apple-sdk_11 was removed as Nixpkgs no longer supports macOS 11; see the 25.11 release notes"; # Added 2025-05-10
   apple-sdk_12 = throw "apple-sdk_12 was removed as Nixpkgs no longer supports macOS 12; see the 25.11 release notes"; # Added 2025-05-10
   apple-sdk_13 = throw "apple-sdk_13 was removed as Nixpkgs no longer supports macOS 13; see the 25.11 release notes"; # Added 2025-05-10
+  applgrid = throw "'applgrid' has been removed as it is no longer maintained"; # Added 2025-12-23
   appthreat-depscan = throw "'appthreat-depscan' has been renamed to/replaced by 'dep-scan'"; # Converted to throw 2025-10-27
   arangodb = throw "arangodb has been removed, as it was unmaintained and the packaged version does not build with supported GCC versions"; # Added 2025-08-12
   arc-browser = throw "arc-browser was removed due to being unmaintained"; # Added 2025-09-03
