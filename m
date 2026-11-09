From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_ocamlPackages.angstrom:_disable_tests_with_alcotest?= =?utf-8?q?_=E2=89=A5_1.10?=
Date: Mon, 09 Nov 2026 13:37:13 +0000
Message-ID: <585466.patch.4d808bbfaee0@nixpkgs.nixlore.dev>
In-Reply-To: <585466@nixpkgs.nixlore.dev>
References: <585466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585466/commits/4d808bbfaee0abbc106b7ca89940c978d4800ccf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/angstrom/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/angstrom/default.nix b/pkgs/development/ocaml-modules/angstrom/default.nix
index 2c2dce35b4fc..d7a2c97791c7 100644
--- a/pkgs/development/ocaml-modules/angstrom/default.nix
+++ b/pkgs/development/ocaml-modules/angstrom/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildDunePackage,
-  ocaml,
   ocaml-syntax-shims,
   alcotest,
   bigstringaf,
@@ -14,8 +13,6 @@ buildDunePackage (finalAttrs: {
   pname = "angstrom";
   version = "0.16.1";
 
-  minimalOCamlVersion = "4.04";
-
   src = fetchFromGitHub {
     owner = "inhabitedtype";
     repo = "angstrom";
@@ -29,7 +26,7 @@ buildDunePackage (finalAttrs: {
   ];
   buildInputs = [ ocaml-syntax-shims ];
   propagatedBuildInputs = [ bigstringaf ];
-  doCheck = lib.versionAtLeast ocaml.version "4.08";
+  doCheck = lib.versionOlder alcotest.version "1.10";
 
   passthru.updateScript = gitUpdater { };
 
