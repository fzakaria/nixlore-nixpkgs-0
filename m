From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.ocaml-syntax-shims: small cleaning
Date: Fri, 05 Dec 2025 20:13:22 +0000
Message-ID: <468217.patch.8a329ea2574f@nixpkgs.nixlore.dev>
In-Reply-To: <468217@nixpkgs.nixlore.dev>
References: <468217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468217/commits/8a329ea2574f97f4829bb1edd9f6999581102654
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e56d357ac75c8fc901ad0270b9b6649059d87de)
---
 .../ocaml-syntax-shims/default.nix             | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix b/pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix
index e3539194e111..00dc61f326af 100644
--- a/pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix
@@ -4,26 +4,22 @@
   fetchurl,
 }:
 
-buildDunePackage rec {
-  minimumOCamlVersion = "4.02.3";
-
+buildDunePackage (finalAttrs: {
   pname = "ocaml-syntax-shims";
   version = "1.0.0";
 
   src = fetchurl {
-    url = "https://github.com/ocaml-ppx/${pname}/releases/download/${version}/${pname}-${version}.tbz";
-    sha256 = "1j7848khli4p7j8i2kmnvhdnhcwhy3zgdpf5ds5ic30ax69y3cl9";
+    url = "https://github.com/ocaml-ppx/ocaml-syntax-shims/releases/download/${finalAttrs.version}/ocaml-syntax-shims-${finalAttrs.version}.tbz";
+    hash = "sha256-ibLhk+kKDBaLbsXd9v7wkDNoG9y2ThGRPJdECici6Mg=";
   };
 
-  useDune2 = true;
-
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/ocaml-ppx/ocaml-syntax-shims";
     description = "Backport new syntax to older OCaml versions";
     mainProgram = "ocaml-syntax-shims";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sternenseemann ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sternenseemann ];
   };
-}
+})
