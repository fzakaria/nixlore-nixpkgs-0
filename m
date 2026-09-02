From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hol_light: 0-unstable-2026-05-19 -> 0-unstable-2026-09-02
Date: Wed, 02 Sep 2026 03:31:34 +0000
Message-ID: <558986.patch.bac047125692@nixpkgs.nixlore.dev>
In-Reply-To: <558986@nixpkgs.nixlore.dev>
References: <558986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558986/commits/bac047125692620c3577cf6611e88bf4fa1550dd
X-GitHub-Login: mkannwischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build with the default OCaml again as upstream has added OCaml 5.5
support.
Drop the pa_j chooser patch as it was merged upstream.

Signed-off-by: Matthias J. Kannwischer <matthias@zerorisc.com>
---
 ...a_j-accept-camlp5-8.05-for-OCaml-5.4.patch | 22 -------------------
 pkgs/by-name/ho/hol_light/package.nix         | 12 +++++-----
 2 files changed, 5 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/ho/hol_light/0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch

diff --git a/pkgs/by-name/ho/hol_light/0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch b/pkgs/by-name/ho/hol_light/0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch
deleted file mode 100644
index b47e4a62c486..000000000000
--- a/pkgs/by-name/ho/hol_light/0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
-Date: Sat, 30 May 2026 16:37:44 +0800
-Subject: pa_j: accept camlp5 8.05 for OCaml 5.4
-
-Signed-off-by: Matthias J. Kannwischer <matthias@zerorisc.com>
----
- pa_j/chooser.sh | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/pa_j/chooser.sh b/pa_j/chooser.sh
-index 5ec8d00..de5c8c8 100755
---- a/pa_j/chooser.sh
-+++ b/pa_j/chooser.sh
-@@ -20,7 +20,7 @@ CAMLP5_FULL_VERSION=`camlp5 -v 2>&1 | cut -f3 -d' ' | cut -f1-3 -d'.' | cut -f1
- 
- if test ${OCAML_BINARY_VERSION} = "3.0"
- then echo "pa_j_${OCAML_VERSION}.ml"
--elif test ${CAMLP5_FULL_VERSION} = "8.04.00"
-+elif test ${CAMLP5_BINARY_VERSION} = "8.04" -o ${CAMLP5_BINARY_VERSION} = "8.05"
- then
-   if test ${OCAML_BINARY_VERSION} = "5.4"
-   then echo "pa_j_5.4_8.04.00.ml"
diff --git a/pkgs/by-name/ho/hol_light/package.nix b/pkgs/by-name/ho/hol_light/package.nix
index 774b66c67c7e..00297dfc320e 100644
--- a/pkgs/by-name/ho/hol_light/package.nix
+++ b/pkgs/by-name/ho/hol_light/package.nix
@@ -4,13 +4,13 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   writeText,
-  ocaml-ng,
+  ocamlPackages,
   ledit,
   bash,
 }:
 
 let
-  inherit (ocaml-ng.ocamlPackages_5_4)
+  inherit (ocamlPackages)
     ocaml
     findlib
     zarith
@@ -37,18 +37,16 @@ in
 
 stdenv.mkDerivation {
   pname = "hol_light";
-  version = "0-unstable-2026-05-19";
+  version = "0-unstable-2026-09-02";
 
   src = fetchFromGitHub {
     owner = "jrh13";
     repo = "hol-light";
-    rev = "9b510bc76da4cecf6e509be44d327c9236ec273f";
-    hash = "sha256-QaTDrGHpHvEde2AK/SD7eM+bAC9vN5o+dQqW1oau1Yo=";
+    rev = "72f2059e632021b940636156925a7500a3f253fd";
+    hash = "sha256-oLIqXHwukYyJBgbglIWVcY6S5fJoWnefxMQmcwoOpek=";
   };
 
   patches = [
-    # Accept camlp5 8.05 in the pa_j chooser; submitted upstream.
-    ./0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch
     # Link findlib into ocaml-hol so `#use "topfind"` works in the sandbox.
     ./0002-link-findlib-into-ocaml-hol.patch
   ];
