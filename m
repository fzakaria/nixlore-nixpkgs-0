From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.cascade:_0-unstable-2026-06-26_?= =?utf-8?q?=E2=86=92_1.1.0?=
Date: Mon, 12 Oct 2026 06:47:26 +0000
Message-ID: <573081.patch.c99efb351e20@nixpkgs.nixlore.dev>
In-Reply-To: <573081@nixpkgs.nixlore.dev>
References: <573081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573081/commits/c99efb351e2011086af103a979c8bb97a0c8f8db
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/cascade/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cascade/default.nix b/pkgs/development/ocaml-modules/cascade/default.nix
index e59bc6fec7d0..2dfaa637fb83 100644
--- a/pkgs/development/ocaml-modules/cascade/default.nix
+++ b/pkgs/development/ocaml-modules/cascade/default.nix
@@ -7,33 +7,33 @@
   lib,
   logs,
   mdx,
-  memtrace,
   psq,
+  uri,
   uutf,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "cascade";
-  version = "0-unstable-2026-06-26";
+  version = "1.1.0";
   minimalOCamlVersion = "5.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "samoht";
     repo = "cascade";
-    rev = "434c07be7ec1a63213a234946d57937e4d080feb";
-    hash = "sha256-6g8UKsXdR0PxihrOiMVC36q7+bomMByPDbmuISL7h4U=";
+    tag = finalAttrs.version;
+    hash = "sha256-JxlD8wVqbc3tuT/Utwy8K2kEXtf6aeWPMVA246e6lLw=";
   };
 
   propagatedBuildInputs = [
     dune-build-info
     logs
     psq
+    uri
     uutf
   ];
   buildInputs = [
     lambdasoup
-    memtrace
   ];
 
   nativeCheckInputs = [ mdx.bin ];
