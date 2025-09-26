From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.ocaml-sat-solvers:_0.4_=E2=86=92_?= =?utf-8?q?0.8?=
Date: Fri, 26 Sep 2025 08:14:26 +0000
Message-ID: <446112.c3337295094@nixpkgs.nixlore.dev>
In-Reply-To: <446112@nixpkgs.nixlore.dev>
References: <446112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446112#issuecomment-3337295094
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocaml minisat failed to build on darwin due to some c++ headers not in clang by default

any chance you could include this?

```patch
diff --git i/pkgs/development/ocaml-modules/minisat/default.nix w/pkgs/development/ocaml-modules/minisat/default.nix
index 0148f37c1fca..ee33203da24c 100644
--- i/pkgs/development/ocaml-modules/minisat/default.nix
+++ w/pkgs/development/ocaml-modules/minisat/default.nix
@@ -1,10 +1,11 @@
 {
   lib,
+  stdenv,
   buildDunePackage,
   fetchFromGitHub,
 }:

-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "minisat";
   version = "0.6";

@@ -13,14 +14,18 @@ buildDunePackage rec {
   src = fetchFromGitHub {
     owner = "c-cube";
     repo = "ocaml-minisat";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-dH0Ndlyo/DTZ6Ao1S478aBuxoZFSkRBi5HblkTWCPas=";
   };

+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_CFLAGS_COMPILE = "-I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1";
+  };
+
   meta = {
     homepage = "https://c-cube.github.io/ocaml-minisat/";
     description = "Simple bindings to Minisat-C";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ mgttlinger ];
   };
-}
+})
```
