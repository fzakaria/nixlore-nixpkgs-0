From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocamlfuse: drop
Date: Wed, 22 Jul 2026 01:21:28 +0000
Message-ID: <544403.patch.a2ecb16d6f65@nixpkgs.nixlore.dev>
In-Reply-To: <544403@nixpkgs.nixlore.dev>
References: <544403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544403/commits/a2ecb16d6f65a0ccfcee87a9f3c4e22756103aa8
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocamlfuse/default.nix       | 40 -------------------
 pkgs/top-level/ocaml-packages.nix             |  3 +-
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/ocamlfuse/default.nix

diff --git a/pkgs/development/ocaml-modules/ocamlfuse/default.nix b/pkgs/development/ocaml-modules/ocamlfuse/default.nix
deleted file mode 100644
index 977bf64866e2..000000000000
--- a/pkgs/development/ocaml-modules/ocamlfuse/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildDunePackage,
-  fetchFromGitHub,
-  camlidl,
-  fuse,
-  dune-configurator,
-}:
-
-buildDunePackage (finalAttrs: {
-  pname = "ocamlfuse";
-  version = "2.7.1_cvs13";
-
-  src = fetchFromGitHub {
-    owner = "astrada";
-    repo = "ocamlfuse";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-h1ExohTlr1gP2DwHKQW3PTwz6d3pust5gdeyTHJ2KBk=";
-  };
-
-  postPatch = ''
-    substituteInPlace lib/Fuse_main.c \
-      --replace-warn "<fuse_lowlevel.h>" "<fuse/fuse_lowlevel.h>"
-  '';
-
-  nativeBuildInputs = [ camlidl ];
-  buildInputs = [ dune-configurator ];
-  propagatedBuildInputs = [
-    camlidl
-    fuse
-  ];
-
-  meta = {
-    homepage = "https://sourceforge.net/projects/ocamlfuse";
-    description = "OCaml bindings for FUSE";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ bennofs ];
-  };
-})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 7e85b77a462a..ba3abf469dce 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1574,8 +1574,6 @@ let
           callPackage ../development/ocaml-modules/ocamlformat/ocamlformat-rpc-lib.nix
             { };
 
-        ocamlfuse = callPackage ../development/ocaml-modules/ocamlfuse { };
-
         ocamlgraph = callPackage ../development/ocaml-modules/ocamlgraph { };
         ocamlgraph_gtk = callPackage ../development/ocaml-modules/ocamlgraph/gtk.nix { };
 
@@ -2394,6 +2392,7 @@ let
         ocaml-vdom = throw "2023-10-09: ocamlPackages.ocaml-vdom was renamed to ocamlPackages.vdom";
         ocaml_lwt = throw "ocamlPackages.ocaml_lwt has been renamed to ocamlPackages.lwt"; # Added 2025-12-05
         ocaml_mysql = throw "ocamlPackages.ocaml_mysql is not maintained, use ocamlPackages.mariadb instead";
+        ocamlfuse = throw "ocamlPackages.ocamlfuse has been removed as it depends on fuse2";
         torch = throw "ocamlPackages.torch has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
       }
     )).overrideScope
