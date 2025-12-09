From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.prometheus: 1.2 -> 1.3
Date: Tue, 09 Dec 2025 04:33:30 +0000
Message-ID: <469177.patch.2cf3c05f9cee@nixpkgs.nixlore.dev>
In-Reply-To: <469177@nixpkgs.nixlore.dev>
References: <469177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469177/commits/2cf3c05f9cee0f655a78ba91df64df1d2fbf6082
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/prometheus/default.nix        | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/prometheus/default.nix b/pkgs/development/ocaml-modules/prometheus/default.nix
index 859043639858..bee4f05b8d0d 100644
--- a/pkgs/development/ocaml-modules/prometheus/default.nix
+++ b/pkgs/development/ocaml-modules/prometheus/default.nix
@@ -4,35 +4,32 @@
   buildDunePackage,
   astring,
   asetmap,
-  fmt,
   re,
   lwt,
   alcotest,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "prometheus";
-  version = "1.2";
+  version = "1.3";
 
   src = fetchurl {
-    url = "https://github.com/mirage/prometheus/releases/download/v${version}/prometheus-${version}.tbz";
-    sha256 = "sha256-g2Q6ApprbecdFANO7i6U/v8dCHVcSkHVg9wVMKtVW8s=";
+    url = "https://github.com/mirage/prometheus/releases/download/v${finalAttrs.version}/prometheus-${finalAttrs.version}.tbz";
+    hash = "sha256-4C0UzwaCgqtk5SGIY89rg0dxdrKm63lhdcOaQAa20L8=";
   };
 
-  duneVersion = "3";
-
   propagatedBuildInputs = [
     astring
     asetmap
-    fmt
     re
     lwt
-    alcotest
   ];
 
   meta = {
+    homepage = "https://github.com/mirage/prometheus";
     description = "Client library for Prometheus monitoring";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.ulrikstrid ];
+    changelog = "https://raw.githubusercontent.com/mirage/prometheus/v${finalAttrs.version}/CHANGES.md";
   };
-}
+})
