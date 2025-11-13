From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.lambda-term: small cleaning
Date: Thu, 13 Nov 2025 19:08:58 +0000
Message-ID: <461340.patch.2f8e1ab3beb8@nixpkgs.nixlore.dev>
In-Reply-To: <461340@nixpkgs.nixlore.dev>
References: <461340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461340/commits/2f8e1ab3beb84e2eecf8268b947a489c93112a66
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/lambda-term/default.nix     | 33 ++++---------------
 1 file changed, 7 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lambda-term/default.nix b/pkgs/development/ocaml-modules/lambda-term/default.nix
index 072f33d73957..6b5751f22636 100644
--- a/pkgs/development/ocaml-modules/lambda-term/default.nix
+++ b/pkgs/development/ocaml-modules/lambda-term/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildDunePackage,
-  ocaml,
   zed,
   lwt_log,
   lwt_react,
@@ -11,31 +10,15 @@
   logs,
 }:
 
-let
-  params =
-    if lib.versionAtLeast ocaml.version "4.08" then
-      {
-        version = "3.3.2";
-        sha256 = "sha256-T2DDpHqLar1sgmju0PLvhAZef5VzOpPWcFVhuZlPQmM=";
-      }
-    else
-      {
-        version = "3.1.0";
-        sha256 = "1k0ykiz0vhpyyj9fkss29ajas4fh1xh449j702xkvayqipzj1mkg";
-      };
-in
-
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "lambda-term";
-  inherit (params) version;
-
-  duneVersion = if lib.versionAtLeast ocaml.version "4.08" then "3" else "2";
+  version = "3.3.2";
 
   src = fetchFromGitHub {
     owner = "ocaml-community";
-    repo = pname;
-    rev = version;
-    inherit (params) sha256;
+    repo = "lambda-term";
+    tag = finalAttrs.version;
+    hash = "sha256-T2DDpHqLar1sgmju0PLvhAZef5VzOpPWcFVhuZlPQmM=";
   };
 
   propagatedBuildInputs = [
@@ -43,8 +26,6 @@ buildDunePackage rec {
     lwt_log
     lwt_react
     mew_vi
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "3.3.1") [
     uucp
     logs
   ];
@@ -66,9 +47,9 @@ buildDunePackage rec {
       console applications.
     '';
 
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/ocaml-community/lambda-term";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.gal_bolle ];
     mainProgram = "lambda-term-actions";
   };
-}
+})
