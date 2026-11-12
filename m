From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.otfed:_0.3.1_=E2=86=92_0.3.3?=
Date: Thu, 12 Nov 2026 06:43:22 +0000
Message-ID: <587048.patch.0b25c659f736@nixpkgs.nixlore.dev>
In-Reply-To: <587048@nixpkgs.nixlore.dev>
References: <587048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587048/commits/0b25c659f736278e84424ac04640fa4adbf27771
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/otfed/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/otfed/default.nix b/pkgs/development/ocaml-modules/otfed/default.nix
index 319f7d7fad14..932dcb0f171b 100644
--- a/pkgs/development/ocaml-modules/otfed/default.nix
+++ b/pkgs/development/ocaml-modules/otfed/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildDunePackage,
   fetchFromGitHub,
+  fetchpatch,
   base,
   ppx_deriving,
   ppx_inline_test,
@@ -11,17 +12,23 @@
 
 buildDunePackage (finalAttrs: {
   pname = "otfed";
-  version = "0.3.1";
-
-  minimalOCamlVersion = "4.08";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "gfngfn";
     repo = "otfed";
-    rev = finalAttrs.version;
-    hash = "sha256-6QCom9nrz0B5vCmuBzqsM0zCs8tBLJC6peig+vCgMVA=";
+    tag = finalAttrs.version;
+    hash = "sha256-RxFLlI2qrM/7TmctNB3sPfqkYcZgsc1W3z36xzE5XXY=";
   };
 
+  patches = [
+    # Compatibility with alcotest 1.10
+    (fetchpatch {
+      url = "https://github.com/gfngfn/otfed/commit/2ace054bba629b80af9c70b4599a66a9eb0a33d0.patch";
+      hash = "sha256-0zuHMghD4UuK42dii8J//q35+89y7MGBIDpI9yGPbRM=";
+    })
+  ];
+
   buildInputs = [
     uutf
   ];
