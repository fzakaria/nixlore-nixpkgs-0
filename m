From: "Hraban" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecl: add SBCL as passthru test
Date: Mon, 06 Jul 2026 05:43:50 +0000
Message-ID: <538877.patch.577de1655a88@nixpkgs.nixlore.dev>
In-Reply-To: <538877@nixpkgs.nixlore.dev>
References: <538877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538877/commits/577de1655a882cb4984e5b3103e1057a08407ad1
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ECL is used as the bootstrap compiler for SBCL, which makes it a comprehensive
test for ECL.
---
 pkgs/development/compilers/ecl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/ecl/default.nix b/pkgs/development/compilers/ecl/default.nix
index e1abbcf34c4c..14cc4f5b2466 100644
--- a/pkgs/development/compilers/ecl/default.nix
+++ b/pkgs/development/compilers/ecl/default.nix
@@ -17,6 +17,7 @@
   threadSupport ? true,
   useBoehmgc ? false,
   boehmgc,
+  sbcl,
 }:
 
 let
@@ -80,6 +81,9 @@ stdenv.mkDerivation rec {
     }"
   '';
 
+  # ECL is used as a bootstrap compiler for SBCL.
+  passthru.tests.sbcl = sbcl;
+
   meta = {
     description = "Lisp implementation aiming to be small, fast and easy to embed";
     homepage = "https://common-lisp.net/project/ecl/";
