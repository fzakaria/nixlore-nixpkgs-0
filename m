From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lablgtk-extras: remove at 1.6 (broken)
Date: Mon, 10 Aug 2026 21:31:59 +0000
Message-ID: <551281.patch.f6f97152d55c@nixpkgs.nixlore.dev>
In-Reply-To: <551281@nixpkgs.nixlore.dev>
References: <551281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551281/commits/f6f97152d55c772337e0cc3cb91a14cd316e88f5
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/lablgtk-extras/1.4.nix      | 45 ------------------
 .../ocaml-modules/lablgtk-extras/default.nix  | 47 -------------------
 pkgs/top-level/ocaml-packages.nix             |  7 +--
 3 files changed, 1 insertion(+), 98 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix
 delete mode 100644 pkgs/development/ocaml-modules/lablgtk-extras/default.nix

diff --git a/pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix b/pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix
deleted file mode 100644
index 9fa04045bbcd..000000000000
--- a/pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  ocaml,
-  findlib,
-  camlp4,
-  config-file,
-  lablgtk,
-  xmlm,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ocaml-lablgtk-extras";
-  version = "1.4";
-
-  src = fetchurl {
-    url = "http://forge.ocamlcore.org/frs/download.php/1282/lablgtkextras-${version}.tar.gz";
-    sha256 = "09fqxwdib7r9yxynknc9gv3jw2hnhj5cak7q5jngk6m8rzvmhfcc";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    ocaml
-    findlib
-    camlp4
-  ];
-  propagatedBuildInputs = [
-    config-file
-    lablgtk
-    xmlm
-  ];
-
-  createFindlibDestdir = true;
-
-  meta = {
-    platforms = ocaml.meta.platforms or [ ];
-    maintainers = with lib.maintainers; [ vbgl ];
-    homepage = "http://gtk-extras.forge.ocamlcore.org/";
-    description = "Collection of libraries and modules useful when developing OCaml/LablGtk2 applications";
-    license = lib.licenses.lgpl2Plus;
-    branch = "1.4";
-  };
-}
diff --git a/pkgs/development/ocaml-modules/lablgtk-extras/default.nix b/pkgs/development/ocaml-modules/lablgtk-extras/default.nix
deleted file mode 100644
index 172e1d539e27..000000000000
--- a/pkgs/development/ocaml-modules/lablgtk-extras/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  ocaml,
-  findlib,
-  camlp4,
-  config-file,
-  lablgtk,
-  xmlm,
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.6";
-  pname = "ocaml${ocaml.version}-lablgtk-extras";
-  src = fetchFromGitLab {
-    domain = "framagit.org";
-    owner = "zoggy";
-    repo = "lablgtk-extras";
-    rev = "release-${version}";
-    sha256 = "1bbdp5j18s582mmyd7qiaq1p08g2ag4gl7x65pmzahbhg719hjda";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    ocaml
-    findlib
-    camlp4
-  ];
-  propagatedBuildInputs = [
-    config-file
-    lablgtk
-    xmlm
-  ];
-
-  createFindlibDestdir = true;
-
-  meta = {
-    inherit (ocaml.meta) platforms;
-    maintainers = with lib.maintainers; [ vbgl ];
-    homepage = "https://framagit.org/zoggy/lablgtk-extras/";
-    description = "Collection of libraries and modules useful when developing OCaml/LablGtk2 applications";
-    license = lib.licenses.lgpl2Plus;
-    broken = lib.versionOlder ocaml.version "4.02" || lib.versionAtLeast ocaml.version "4.13";
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 55158716f6ec..2bf80661a585 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1079,12 +1079,6 @@ let
 
         lablgtk = callPackage ../development/ocaml-modules/lablgtk { };
 
-        lablgtk-extras =
-          if lib.versionOlder "4.02" ocaml.version then
-            callPackage ../development/ocaml-modules/lablgtk-extras { }
-          else
-            callPackage ../development/ocaml-modules/lablgtk-extras/1.4.nix { };
-
         lablgtk3 = callPackage ../development/ocaml-modules/lablgtk3 { };
 
         lablgtk3-gtkspell3 = callPackage ../development/ocaml-modules/lablgtk3/gtkspell3.nix { };
@@ -2382,6 +2376,7 @@ let
         dune_3 = pkgs.dune_3; # Added 2025-12-08
         gd4o = throw "ocamlPackages.gd4o is not maintained, use ocamlPackages.gd instead";
         hol_light = pkgs.hol_light; # Added 2026-06-02
+        lablgtk-extras = throw "lablgtk-extras has been removed as it depends on sourceview2, which has been removed from nixpkgs"; # Added 2026-08-11
         notty = throw "2026-05-05: notty is no longer maintained, use notty-community instead";
         ocaml-freestanding = throw "ocamlPackages.ocaml-freestanding has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
         ocaml-vdom = throw "2023-10-09: ocamlPackages.ocaml-vdom was renamed to ocamlPackages.vdom";
