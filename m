From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dune_1: remove
Date: Thu, 13 Nov 2025 08:23:52 +0000
Message-ID: <461177.patch.731486716340@nixpkgs.nixlore.dev>
In-Reply-To: <461177@nixpkgs.nixlore.dev>
References: <461177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461177/commits/731486716340ba85d1f3697b5a6257c901dc926b
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/ocaml.section.md | 12 +++----
 pkgs/build-support/ocaml/dune.nix         |  3 +-
 pkgs/development/tools/ocaml/dune/1.nix   | 43 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 pkgs/top-level/all-packages.nix           |  1 -
 pkgs/top-level/ocaml-packages.nix         |  2 --
 6 files changed, 8 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/development/tools/ocaml/dune/1.nix

diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
index 1f5aa96739e5..55739e652aad 100644
--- a/doc/languages-frameworks/ocaml.section.md
+++ b/doc/languages-frameworks/ocaml.section.md
@@ -43,12 +43,12 @@ Here is a simple package example.
 
 - It uses the `fetchFromGitHub` fetcher to get its source.
 
-- It also accepts a `duneVersion` parameter (valid values are `"1"`, `"2"`, and
-  `"3"`). The recommended practice is to set it only if you don't want the default
-  value and/or it depends on something else like package version. You might see
-  a not-supported argument `useDune2`. The behavior was `useDune2 = true;` =>
-  `duneVersion = "2";` and `useDune2 = false;` => `duneVersion = "1";`. It was
-  used at the time when dune3 didn't exist.
+- It also accepts a `duneVersion` parameter (valid values are `"2"`, and
+  `"3"`). The recommended practice is to set it only if you don't want the
+  default value and/or it depends on something else like package version. You
+  might see a not-supported argument `useDune2`. The behavior was `useDune2 =
+  true;` => `duneVersion = "2";` and `useDune2 = false;` => `duneVersion =
+  "1";`. It was used at the time when dune3 didn't exist.
 
 - It sets the optional `doCheck` attribute such that tests will be run with
   `dune runtest -p angstrom` after the build (`dune build -p angstrom`) is
diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index 55d14c68af97..cbd1957dc2a8 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -3,7 +3,6 @@
   stdenv,
   ocaml,
   findlib,
-  dune_1,
   dune_2,
   dune_3,
 }:
@@ -30,7 +29,7 @@ lib.extendMkDerivation {
           dune-version = args.duneVersion or "3";
         in
         {
-          "1" = dune_1;
+          "1" = throw "Support for dune version 1 has been removed";
           "2" = dune_2;
           "3" = dune_3;
         }
diff --git a/pkgs/development/tools/ocaml/dune/1.nix b/pkgs/development/tools/ocaml/dune/1.nix
deleted file mode 100644
index 112a78c2509a..000000000000
--- a/pkgs/development/tools/ocaml/dune/1.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  ocaml,
-  findlib,
-  ncurses,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dune";
-  version = "1.11.4";
-  src = fetchurl {
-    url = "https://github.com/ocaml/dune/releases/download/${version}/dune-build-info-${version}.tbz";
-    sha256 = "1rkc8lqw30ifjaz8d81la6i8j05ffd0whpxqsbg6dci16945zjvp";
-  };
-
-  nativeBuildInputs = [
-    ocaml
-    findlib
-  ];
-  buildInputs = [ ncurses ];
-  strictDeps = true;
-
-  buildFlags = [ "release" ];
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "LIBDIR=$(OCAMLFIND_DESTDIR)"
-  ];
-
-  dontAddPrefix = true;
-  dontAddStaticConfigureFlags = true;
-  configurePlatforms = [ ];
-
-  meta = with lib; {
-    homepage = "https://dune.build/";
-    description = "Composable build system";
-    maintainers = [ maintainers.vbgl ];
-    license = licenses.mit;
-    broken = lib.versionOlder ocaml.version "4.02" || lib.versionAtLeast ocaml.version "4.12";
-    inherit (ocaml.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 71e7b8bda41b..645d34baada4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -516,6 +516,7 @@ mapAliases {
   duckstation-bin = duckstation; # Added 2025-09-20
   dumb = throw "'dumb' has been archived by upstream. Upstream recommends libopenmpt as a replacement."; # Added 2025-09-14
   dump1090 = throw "'dump1090' has been renamed to/replaced by 'dump1090-fa'"; # Converted to throw 2025-10-27
+  dune_1 = throw "'dune_1' has been removed"; # Added 2025-11-13
   eask = throw "'eask' has been renamed to/replaced by 'eask-cli'"; # Converted to throw 2025-10-27
   easyloggingpp = throw "easyloggingpp has been removed, as it is deprecated upstream and does not build with CMake 4"; # Added 2025-09-17
   EBTKS = throw "'EBTKS' has been renamed to/replaced by 'ebtks'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4aedb08df141..0cf76772b6b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1899,7 +1899,6 @@ with pkgs;
 
   inherit (ocamlPackages) dot-merlin-reader;
 
-  inherit (ocaml-ng.ocamlPackages_4_10) dune_1;
   inherit (ocamlPackages) dune_2 dune_3 dune-release;
 
   dvc = with python3.pkgs; toPythonApplication dvc;
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 12fff6c42b44..1a280baba93d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -464,8 +464,6 @@ let
 
         dum = callPackage ../development/ocaml-modules/dum { };
 
-        dune_1 = callPackage ../development/tools/ocaml/dune/1.nix { };
-
         dune_2 = callPackage ../development/tools/ocaml/dune/2.nix { };
 
         dune_3 = callPackage ../development/tools/ocaml/dune/3.nix { };
