From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.batteries:_3.10.0_=E2=86=92_3.11.0?=
Date: Fri, 26 Jun 2026 18:25:40 +0000
Message-ID: <535762.patch.10736c2cd313@nixpkgs.nixlore.dev>
In-Reply-To: <535762@nixpkgs.nixlore.dev>
References: <535762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535762/commits/10736c2cd31375237cf0e531d1f06b3fcf497741
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb6d0e7a2cdc5331edc30580399c75fc10b86c66)
---
 pkgs/development/ocaml-modules/batteries/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/batteries/default.nix b/pkgs/development/ocaml-modules/batteries/default.nix
index 707c855b4944..adf0cfd38fd5 100644
--- a/pkgs/development/ocaml-modules/batteries/default.nix
+++ b/pkgs/development/ocaml-modules/batteries/default.nix
@@ -2,26 +2,23 @@
   lib,
   fetchFromGitHub,
   buildDunePackage,
-  ocaml,
   ounit,
   qtest,
   qcheck,
   num,
   camlp-streams,
-  doCheck ? lib.versionAtLeast ocaml.version "4.08",
+  doCheck ? true,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "batteries";
-  version = "3.10.0";
-
-  minimalOCamlVersion = "4.05";
+  version = "3.11.0";
 
   src = fetchFromGitHub {
     owner = "ocaml-batteries-team";
     repo = "batteries-included";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cD0O4kEDE58yCYnUuS83O1CJNHJuCGVhvKJSKQeQGkc=";
+    hash = "sha256-RFozhk/kGgBg/2WnTYCNwi+kZwJ+l5o7z0YVons5yyw=";
   };
 
   nativeCheckInputs = [ qtest ];
