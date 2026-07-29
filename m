From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.spdx=5Flicenses:_1.4.0_=E2=86=92_1.5.?= =?utf-8?q?0?=
Date: Wed, 29 Jul 2026 02:27:10 +0000
Message-ID: <546925.patch.e462a3c24928@nixpkgs.nixlore.dev>
In-Reply-To: <546925@nixpkgs.nixlore.dev>
References: <546925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546925/commits/e462a3c24928ebdbcee6aa3fdafb5b14552bb6c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/spdx_licenses/default.nix     | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/spdx_licenses/default.nix b/pkgs/development/ocaml-modules/spdx_licenses/default.nix
index a8b65751c5c3..82bf90aa0c88 100644
--- a/pkgs/development/ocaml-modules/spdx_licenses/default.nix
+++ b/pkgs/development/ocaml-modules/spdx_licenses/default.nix
@@ -2,23 +2,26 @@
   lib,
   fetchurl,
   buildDunePackage,
+  alcotest,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "spdx_licenses";
-  version = "1.4.0";
-
-  minimalOCamlVersion = "4.08";
+  version = "1.5.0";
 
   src = fetchurl {
-    url = "https://github.com/kit-ty-kate/spdx_licenses/releases/download/v${version}/spdx_licenses-${version}.tar.gz";
-    hash = "sha256-slXewgDbf1US8kk/NaxOoicnkwdliUOq+SemkjvyUis=";
+    url = "https://github.com/kit-ty-kate/spdx_licenses/releases/download/v${finalAttrs.version}/spdx_licenses-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Q+z+B/2yHiiulK/FY75fd4+Lyt5fTcJgZwBWdzgy4EQ=";
   };
 
+  doCheck = true;
+
+  checkInputs = [ alcotest ];
+
   meta = {
     homepage = "https://github.com/kit-ty-kate/spdx_licenses";
     description = "Library providing a strict SPDX License Expression parser";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.vbgl ];
   };
-}
+})
