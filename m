From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pal: drop
Date: Mon, 25 Aug 2025 02:40:47 +0000
Message-ID: <436649.patch.fc50449abe12@nixpkgs.nixlore.dev>
In-Reply-To: <436649@nixpkgs.nixlore.dev>
References: <436649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436649/commits/fc50449abe121bf169b9cf541ea2fb0ab6780eca
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The software build has failed. It has no maintainer, the upstream project has not been updated for years, and it is difficult to maintain. It should be removed.
---
 pkgs/by-name/pa/pal/package.nix | 42 ---------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/pa/pal/package.nix

diff --git a/pkgs/by-name/pa/pal/package.nix b/pkgs/by-name/pa/pal/package.nix
deleted file mode 100644
index f8189b385860..000000000000
--- a/pkgs/by-name/pa/pal/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  glib,
-  gettext,
-  readline,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pal";
-  version = "0.4.3";
-  src = fetchurl {
-    url = "mirror://sourceforge/palcal/pal-${version}.tgz";
-    sha256 = "072mahxvd7lcvrayl32y589w4v3vh7bmlcnhiksjylknpsvhqiyf";
-  };
-
-  patchPhase = ''
-    sed -i -e 's/-o root//' -e 's,ESTDIR}/etc,ESTDIR}'$out/etc, src/Makefile
-    sed -i -e 's,/etc/pal\.conf,'$out/etc/pal.conf, src/input.c
-  '';
-
-  makeFlags = [ "prefix=$(out)" ];
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    glib
-    gettext
-    readline
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  meta = {
-    homepage = "https://palcal.sourceforge.net/";
-    description = "Command-line calendar program that can keep track of events";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = with lib.platforms; linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6a6ac68b11a7..2e8c1080b18a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1798,6 +1798,7 @@ mapAliases {
   packet-cli = throw "'packet-cli' has been renamed to/replaced by 'metal-cli'"; # Converted to throw 2024-10-17
   paco = throw "'paco' has been removed as it has been abandoned"; # Added 2025-04-30
   inherit (perlPackages) pacup;
+  pal = throw "pal has been removed, as it was broken"; # Added 2025-08-25
   panopticon = throw "'panopticon' has been removed because it is unmaintained upstream"; # Added 2025-01-25
   paperoni = throw "paperoni has been removed, because it is unmaintained"; # Added 2024-07-14
   paperless = throw "'paperless' has been renamed to/replaced by 'paperless-ngx'"; # Converted to throw 2024-10-17
