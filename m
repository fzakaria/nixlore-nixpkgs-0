From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ocamlPackages.markup: small cleaning
Date: Thu, 27 Nov 2025 10:04:04 +0000
Message-ID: <465554.patch.920b55163eb4@nixpkgs.nixlore.dev>
In-Reply-To: <465554@nixpkgs.nixlore.dev>
References: <465554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465554/commits/920b55163eb4da6aae088431ea5cec834d1f9d45
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dc0e174bbb7c8f6c41bd51c809fac103437d6e4e)
---
 .../ocaml-modules/markup/default.nix           | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/markup/default.nix b/pkgs/development/ocaml-modules/markup/default.nix
index 85a9afd80a22..4ef00e759c96 100644
--- a/pkgs/development/ocaml-modules/markup/default.nix
+++ b/pkgs/development/ocaml-modules/markup/default.nix
@@ -8,17 +8,15 @@
   ounit2,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "markup";
   version = "1.0.3";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "aantron";
     repo = "markup.ml";
-    rev = version;
-    sha256 = "sha256-tsXz39qFSyL6vPYKG7P73zSEiraaFuOySL1n0uFij6k=";
+    tag = finalAttrs.version;
+    hash = "sha256-tsXz39qFSyL6vPYKG7P73zSEiraaFuOySL1n0uFij6k=";
   };
 
   propagatedBuildInputs = [
@@ -27,13 +25,13 @@ buildDunePackage rec {
   ];
 
   checkInputs = [ ounit2 ];
-  doCheck = lib.versionAtLeast ocaml.version "4.08";
+  doCheck = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/aantron/markup.ml/";
     description = "Pair of best-effort parsers implementing the HTML5 and XML specifications";
-    license = licenses.mit;
-    maintainers = with maintainers; [ gal_bolle ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gal_bolle ];
   };
 
-}
+})
