From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_ocamlPackages.dream:_1.0.0-=CE=B18_=E2=86=92_1.0.0?=
Date: Wed, 25 Nov 2026 13:16:54 +0000
Message-ID: <593059.patch.692ec75ffc3a@nixpkgs.nixlore.dev>
In-Reply-To: <593059@nixpkgs.nixlore.dev>
References: <593059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593059/commits/692ec75ffc3a5675ed365773ea9362436d9f0638
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.caqti: 2.3.2 → 3.1.0
ocamlPackages.lambdapi: fix for dream ≥ 1.0.0

(cherry picked from commit d75e835bd17757c3590f413cac2301738b61bda0)
---
 .../ocaml-modules/caqti/default.nix           |  6 +--
 .../ocaml-modules/dream/default.nix           | 40 +++----------------
 .../ocaml-modules/dream/httpun.patch          | 20 ----------
 pkgs/development/ocaml-modules/dream/pure.nix |  8 ++--
 .../ocaml-modules/lambdapi/default.nix        |  6 +++
 5 files changed, 18 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/dream/httpun.patch

diff --git a/pkgs/development/ocaml-modules/caqti/default.nix b/pkgs/development/ocaml-modules/caqti/default.nix
index 006f00de067d..23e6e0461351 100644
--- a/pkgs/development/ocaml-modules/caqti/default.nix
+++ b/pkgs/development/ocaml-modules/caqti/default.nix
@@ -19,13 +19,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "caqti";
-  version = "2.3.2";
-
-  minimalOCamlVersion = "4.08";
+  version = "3.1.0";
 
   src = fetchurl {
     url = "https://github.com/paurkedal/ocaml-caqti/releases/download/v${finalAttrs.version}/caqti-v${finalAttrs.version}.tbz";
-    hash = "sha256-j2wXJLWawipcZXyeU7mhcG457NRi6ClYsM6ojkPwq6c=";
+    hash = "sha256-Q8/X1BYnviaUSdHxfElih20rOD0S/owFdODgeqPZUkM=";
   };
 
   buildInputs = [ dune-site ];
diff --git a/pkgs/development/ocaml-modules/dream/default.nix b/pkgs/development/ocaml-modules/dream/default.nix
index 742d17703f62..d1e0356e3749 100644
--- a/pkgs/development/ocaml-modules/dream/default.nix
+++ b/pkgs/development/ocaml-modules/dream/default.nix
@@ -15,54 +15,26 @@
   lwt_ssl,
   magic-mime,
   markup,
-  mirage-clock,
   mirage-crypto-rng,
+  mirage-ptime,
+  ptime,
   multipart_form-lwt,
   ssl,
   unstrctrd,
   uri,
   yojson,
-  # for mirage-crypto-rng-lwt 1.2.0
-  # It is removed from mirage-crypto 2.1.0 now.
-  fetchurl,
-  duration,
-  logs,
-  mtime,
-  lwt,
 }:
 
-let
-  mirage-crypto-rng-lwt = buildDunePackage (finalAttrs: {
-    pname = "mirage-crypto-rng-lwt";
-    version = "1.2.0";
-    src = fetchurl {
-      url = "https://github.com/mirage/mirage-crypto/releases/download/v${finalAttrs.version}/mirage-crypto-${finalAttrs.version}.tbz";
-      hash = "sha256-CVQrzZbB02j/m6iFMQX0wXgdjJTCQA3586wGEO4H5n4=";
-    };
-    doCheck = true;
-    propagatedBuildInputs = [
-      mirage-crypto-rng
-      duration
-      logs
-      mtime
-      lwt
-    ];
-  });
-in
-
 buildDunePackage {
   pname = "dream";
 
   inherit (dream-pure) version src;
 
-  # Compatibility with httpun 0.2.0 and h2 0.13
-  patches = [ ./httpun.patch ];
-
   buildInputs = [ lwt_ppx ];
 
   propagatedBuildInputs = [
-    camlp-streams
     caqti-lwt
+    camlp-streams
     cstruct
     digestif
     dream-httpaf
@@ -75,14 +47,14 @@ buildDunePackage {
     lwt_ssl
     magic-mime
     markup
-    mirage-clock
     mirage-crypto-rng
-    mirage-crypto-rng-lwt
+    mirage-ptime
     multipart_form-lwt
+    ptime
+    yojson
     ssl
     unstrctrd
     uri
-    yojson
   ];
 
   meta = dream-pure.meta // {
diff --git a/pkgs/development/ocaml-modules/dream/httpun.patch b/pkgs/development/ocaml-modules/dream/httpun.patch
deleted file mode 100644
index fe47b4e6ba45..000000000000
--- a/pkgs/development/ocaml-modules/dream/httpun.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/src/http/adapt.ml b/src/http/adapt.ml
-index c6bd416..5b01e17 100644
---- a/src/http/adapt.ml
-+++ b/src/http/adapt.ml
-@@ -74,7 +74,7 @@ let forward_body
-     response
-     (Httpun.Body.Writer.write_string body)
-     (Httpun.Body.Writer.write_bigstring body)
--    (Httpun.Body.Writer.flush body)
-+    (fun f -> Httpun.Body.Writer.flush body (fun _ -> f ()))
-     (fun _code -> Httpun.Body.Writer.close body)
- 
- let forward_body_h2
-@@ -85,5 +85,5 @@ let forward_body_h2
-     response
-     (H2.Body.Writer.write_string body)
-     (H2.Body.Writer.write_bigstring body)
--    (H2.Body.Writer.flush body)
-+    (fun f -> H2.Body.Writer.flush body (fun _ -> f ()))
-     (fun _code -> H2.Body.Writer.close body)
diff --git a/pkgs/development/ocaml-modules/dream/pure.nix b/pkgs/development/ocaml-modules/dream/pure.nix
index b22846938242..2a414132c481 100644
--- a/pkgs/development/ocaml-modules/dream/pure.nix
+++ b/pkgs/development/ocaml-modules/dream/pure.nix
@@ -12,11 +12,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "dream-pure";
-  version = "1.0.0-alpha8";
+  version = "1.0.0";
 
   src = fetchurl {
-    url = "https://github.com/aantron/dream/releases/download/${finalAttrs.version}/dream-${finalAttrs.version}.tar.gz";
-    hash = "sha256-I+2BKJDAP+XJl0pJYano5iEmvte8fX0UQLhGUslc8pY=";
+    url = "https://github.com/camlworks/dream/releases/download/${finalAttrs.version}/dream-${finalAttrs.version}.tbz";
+    hash = "sha256-vrNn6aviUJfGxDxGbm7ZrDJJI9sKzczazoNl9SEPhW4=";
   };
 
   buildInputs = [ lwt_ppx ];
@@ -31,7 +31,7 @@ buildDunePackage (finalAttrs: {
 
   meta = {
     description = "Shared HTTP types for Dream (server) and Hyper (client)";
-    homepage = "https://aantron.github.io/dream/";
+    homepage = "https://camlworks.github.io/dream/";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.vbgl ];
   };
diff --git a/pkgs/development/ocaml-modules/lambdapi/default.nix b/pkgs/development/ocaml-modules/lambdapi/default.nix
index 23d1053d963c..1929c71899e9 100644
--- a/pkgs/development/ocaml-modules/lambdapi/default.nix
+++ b/pkgs/development/ocaml-modules/lambdapi/default.nix
@@ -35,6 +35,12 @@ buildDunePackage (finalAttrs: {
       url = "https://github.com/Deducteam/lambdapi/commit/8e27c0f668915fbd49e32bdac246d6d515a64dd0.patch";
       hash = "sha256-9CkvH1o81T9LP+IPogKGhoiIDP76/nRfq59ttU7r0fI=";
     })
+    # Compatibility with dream ≥ 1.0.0
+    (fetchpatch {
+      url = "https://github.com/Deducteam/lambdapi/commit/72cc2f10d391932fe078ba5a401765e29a1d4cb7.patch";
+      includes = [ "*.ml" ];
+      hash = "sha256-XL4ECrkeuLtbXiZCUDmT5vruSy+JV8KZxlADLVEGQjA=";
+    })
   ];
 
   nativeBuildInputs = [
