From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.charon: 2026.08.15 -> 2026.12.06
Date: Sun, 06 Dec 2026 20:01:53 +0000
Message-ID: <598431.patch.9f41cde99bd2@nixpkgs.nixlore.dev>
In-Reply-To: <598431@nixpkgs.nixlore.dev>
References: <598431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598431/commits/9f41cde99bd2bfc6fe333de7c2d7f5d4b54cafb4
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.aeneas: 2026.08.15 -> 2026.12.06
---
 pkgs/development/ocaml-modules/aeneas/default.nix |  4 ++--
 pkgs/development/ocaml-modules/charon/default.nix | 10 ++++++++--
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/aeneas/default.nix b/pkgs/development/ocaml-modules/aeneas/default.nix
index 7fe508b5a6d1..92042fcd11cc 100644
--- a/pkgs/development/ocaml-modules/aeneas/default.nix
+++ b/pkgs/development/ocaml-modules/aeneas/default.nix
@@ -18,7 +18,7 @@
 buildDunePackage (finalAttrs: {
   pname = "aeneas";
   # Keep aeneas and charon in sync
-  version = "${charon.version}-daa85d7";
+  version = "${charon.version}-7d2dc39";
   __structuredAttrs = true;
 
   minimalOCamlVersion = "5.1";
@@ -27,7 +27,7 @@ buildDunePackage (finalAttrs: {
     owner = "AeneasVerif";
     repo = "aeneas";
     tag = "nightly-${finalAttrs.version}";
-    hash = "sha256-NuJi6a99GzS/SLvM4wGUTBN4Td2XqD4Ei61eCR8zHWs=";
+    hash = "sha256-m+M+yrAJ/iK/6+xNiQpDKppyhngAG1zcWEFdW51ycgo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
diff --git a/pkgs/development/ocaml-modules/charon/default.nix b/pkgs/development/ocaml-modules/charon/default.nix
index db85e9cfaab5..3876534ff57e 100644
--- a/pkgs/development/ocaml-modules/charon/default.nix
+++ b/pkgs/development/ocaml-modules/charon/default.nix
@@ -5,34 +5,40 @@
 
   # propagatedBuildInputs,
   easy_logging,
+  logs,
   name_matcher_parser,
   ppx_deriving,
+  ppx_deriving_hash,
   unionFind,
   visitors,
   yojson,
+  zarith,
 
   nix-update-script,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "charon";
-  version = "2026.08.15";
+  version = "2026.12.06";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "AeneasVerif";
     repo = "charon";
     tag = "nightly-${finalAttrs.version}";
-    hash = "sha256-ecRxops1EdgTulggQDA2yCFxjMp1LNnF5EEWTIsyIZw=";
+    hash = "sha256-5UTpmGmFgsDZyP0LtpBZfgGsGHpuprT27xPMeS3v/xE=";
   };
 
   propagatedBuildInputs = [
     easy_logging
+    logs
     name_matcher_parser
     ppx_deriving
+    ppx_deriving_hash
     unionFind
     visitors
     yojson
+    zarith
   ];
 
   # The charon-ml test suite requires pre-generated `.llbc` fixtures produced by
