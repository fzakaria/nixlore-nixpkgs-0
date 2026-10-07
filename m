From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.ssl:_0.7.0_=E2=86=92_0.8.0?=
Date: Wed, 07 Oct 2026 08:33:57 +0000
Message-ID: <571217.patch.392d4985f93d@nixpkgs.nixlore.dev>
In-Reply-To: <571217@nixpkgs.nixlore.dev>
References: <571217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571217/commits/392d4985f93d00a82be832471ff0b63103be08a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ssl/default.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ssl/default.nix b/pkgs/development/ocaml-modules/ssl/default.nix
index 7b86332a77d1..842a0b351179 100644
--- a/pkgs/development/ocaml-modules/ssl/default.nix
+++ b/pkgs/development/ocaml-modules/ssl/default.nix
@@ -9,17 +9,17 @@
   pkg-config,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "ssl";
-  version = "0.7.0";
+  version = "0.8.0";
 
-  duneVersion = "3";
+  minimalOCamlVersion = "4.12";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-ssl";
-    rev = "v${version}";
-    hash = "sha256-gi80iwlKaI4TdAVnCyPG03qRWFa19DHdTrA0KMFBAc4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bju77cRwfzxer1VlRN+GLt0wkKbjPIsIQcOTT4zpgU8=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -27,12 +27,8 @@ buildDunePackage rec {
   propagatedBuildInputs = [ openssl ];
 
   __darwinAllowLocalNetworking = true;
-  doCheck = lib.versionAtLeast ocaml.version "4.08";
+  doCheck = lib.versionAtLeast ocaml.version "4.14";
   checkInputs = [ alcotest ];
-  preCheck = ''
-    mkdir -p _build/default/tests/
-    cp tests/digicert_certificate.pem _build/default/tests/
-  '';
 
   meta = {
     homepage = "https://www.liquidsoap.info/ocaml-ssl/ssl/index.html";
@@ -45,4 +41,4 @@ buildDunePackage rec {
       dandellion
     ];
   };
-}
+})
