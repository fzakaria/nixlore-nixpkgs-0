From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdf2djvu: drop
Date: Sat, 06 Dec 2025 17:17:01 +0000
Message-ID: <468475.patch.d5a8fc2f9757@nixpkgs.nixlore.dev>
In-Reply-To: <468475@nixpkgs.nixlore.dev>
References: <468475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468475/commits/d5a8fc2f9757271c0489ea1f61c2b61034506c05
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdf2djvu/package.nix | 69 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/by-name/pd/pdf2djvu/package.nix

diff --git a/pkgs/by-name/pd/pdf2djvu/package.nix b/pkgs/by-name/pd/pdf2djvu/package.nix
deleted file mode 100644
index 2d617b6664f6..000000000000
--- a/pkgs/by-name/pd/pdf2djvu/package.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  autoreconfHook,
-  gettext,
-  libtool,
-  pkg-config,
-  djvulibre,
-  exiv2,
-  fontconfig,
-  graphicsmagick,
-  libjpeg,
-  libuuid,
-  poppler,
-}:
-
-stdenv.mkDerivation rec {
-  version = "0.9.19";
-  pname = "pdf2djvu";
-
-  src = fetchFromGitHub {
-    owner = "jwilk";
-    repo = "pdf2djvu";
-    rev = version;
-    sha256 = "sha256-j4mYdmLZ56qTA1KbWBjBvyTyLaeuIITKYsALRIO7lj0=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    djvulibre
-    exiv2
-    fontconfig
-    graphicsmagick
-    libjpeg
-    libuuid
-    poppler
-  ];
-
-  postPatch = ''
-    substituteInPlace private/autogen \
-      --replace /usr/share/gettext ${gettext}/share/gettext \
-      --replace /usr/share/libtool ${libtool}/share/libtool
-
-    substituteInPlace configure.ac \
-      --replace '$djvulibre_bin_path' ${djvulibre.bin}/bin
-  '';
-
-  preAutoreconf = ''
-    private/autogen
-  '';
-
-  enableParallelBuilding = true;
-
-  # Required by Poppler
-  CXXFLAGS = "-std=c++20";
-
-  meta = with lib; {
-    description = "Creates djvu files from PDF files";
-    homepage = "https://jwilk.net/software/pdf2djvu";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ pSub ];
-    mainProgram = "pdf2djvu";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 62fd46aed46c..0e250b2a0cae 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1238,6 +1238,7 @@ mapAliases {
   pcp = throw "'pcp' has been removed because the upstream repo was archived and it hasn't been updated since 2021"; # Added 2025-09-23
   pcre16 = throw "'pcre16' has been removed because it is obsolete. Consider migrating to 'pcre2' instead."; # Added 2025-05-29
   pcsctools = throw "'pcsctools' has been renamed to/replaced by 'pcsc-tools'"; # Converted to throw 2025-10-27
+  pdf2djvu = throw "pdf2djvu has been removed because it was broken and archived upstream"; # added 2025-12-06
   pdf4tcl = throw "'pdf4tcl' has been renamed to/replaced by 'tclPackages.pdf4tcl'"; # Converted to throw 2025-10-27
   pds = warnAlias "'pds' has been renamed to 'bluesky-pds'" bluesky-pds; # Added 2025-08-20
   pdsadmin = warnAlias "'pdsadmin' has been renamed to 'bluesky-pdsadmin'" bluesky-pdsadmin; # Added 2025-08-20
