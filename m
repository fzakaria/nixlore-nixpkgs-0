From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanoblogger: drop
Date: Wed, 10 Sep 2025 20:52:54 +0000
Message-ID: <441888.patch.c8030ef61ab4@nixpkgs.nixlore.dev>
In-Reply-To: <441888@nixpkgs.nixlore.dev>
References: <441888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441888/commits/c8030ef61ab48a773a21d710291955e3be0c4730
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanoblogger/package.nix | 34 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/na/nanoblogger/package.nix

diff --git a/pkgs/by-name/na/nanoblogger/package.nix b/pkgs/by-name/na/nanoblogger/package.nix
deleted file mode 100644
index db9b13872a01..000000000000
--- a/pkgs/by-name/na/nanoblogger/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  bash,
-}:
-
-stdenv.mkDerivation rec {
-  version = "3.5-rc1";
-  pname = "nanoblogger";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/nanoblogger/${pname}-${version}.tar.gz";
-    sha256 = "09mv52a5f0h3das8x96irqyznm69arfskx472b7w3b9q4a2ipxbq";
-  };
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -r * $out
-    cat > $out/bin/nb << EOF
-    #!${bash}/bin/bash
-    $out/nb "\$@"
-    EOF
-    chmod 755 $out/bin/nb
-  '';
-
-  meta = {
-    description = "Small weblog engine written in Bash for the command line";
-    homepage = "https://nanoblogger.sourceforge.net/";
-    license = lib.licenses.gpl2;
-    mainProgram = "nb";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 50e9ba5bec9a..09b7cf5f4a7a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1665,6 +1665,7 @@ mapAliases {
   ### N ###
 
   namazu = throw "namazu has been removed, as it was broken"; # Added 2025-08-25
+  nanoblogger = throw "nanoblogger has been removed as upstream stopped developement in 2013"; # Added 2025-09-10
   ncdu_2 = ncdu; # Added 2022-07-22
   neocities-cli = neocities; # Added 2024-07-31
   neocomp = throw "neocomp has been remove because it fails to build and was unmaintained upstream"; # Added 2025-04-28
