From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ninja_utils: 0.9.0 -> 1.0.0
Date: Fri, 24 Oct 2025 11:34:51 +0000
Message-ID: <455211.patch.78b661a8004e@nixpkgs.nixlore.dev>
In-Reply-To: <455211@nixpkgs.nixlore.dev>
References: <455211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455211/commits/78b661a8004ec1c2bcc23c1a0adef413edc7af0e
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ninja_utils/default.nix      | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ninja_utils/default.nix b/pkgs/development/ocaml-modules/ninja_utils/default.nix
index 6d92745caacb..9740694f71bf 100644
--- a/pkgs/development/ocaml-modules/ninja_utils/default.nix
+++ b/pkgs/development/ocaml-modules/ninja_utils/default.nix
@@ -1,19 +1,21 @@
 {
   lib,
-  fetchzip,
+  fetchFromGitHub,
   buildDunePackage,
   re,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "ninja_utils";
-  version = "0.9.0";
+  version = "1.0.0";
 
   minimalOCamlVersion = "4.12";
 
-  src = fetchzip {
-    url = "https://github.com/CatalaLang/ninja_utils/archive/refs/tags/${version}.tar.gz";
-    hash = "sha256-VSj1IXfczoI3lSAtOqQPIqsxX+HgyxKzlssKd7By/Lo=";
+  src = fetchFromGitHub {
+    owner = "CatalaLang";
+    repo = "ninja_utils";
+    tag = finalAttrs.version;
+    hash = "sha256-2OYsZVk7/KYHXHTqAAEyVEHzcUCC+vBRU1s1XdfnWaE=";
   };
 
   propagatedBuildInputs = [ re ];
@@ -22,6 +24,6 @@ buildDunePackage rec {
     description = "Small library used to generate Ninja build files";
     homepage = "https://github.com/CatalaLang/ninja_utils";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.stepbrobd ];
   };
-}
+})
