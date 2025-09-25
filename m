From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.buildDunePackage: support fixed point args with `lib.extendMkDerivation`
Date: Thu, 25 Sep 2025 11:15:22 +0000
Message-ID: <446007.patch.73432f59e109@nixpkgs.nixlore.dev>
In-Reply-To: <446007@nixpkgs.nixlore.dev>
References: <446007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446007/commits/73432f59e109ca737abe6cbfbfe8a0a39fa37589
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/ocaml.section.md |  22 ++--
 pkgs/build-support/ocaml/dune.nix         | 135 +++++++++++-----------
 2 files changed, 80 insertions(+), 77 deletions(-)

diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
index 875c1fcad5bd..9b20a8ab32f5 100644
--- a/doc/languages-frameworks/ocaml.section.md
+++ b/doc/languages-frameworks/ocaml.section.md
@@ -75,7 +75,7 @@ Here is a simple package example.
   ppx_let,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "angstrom";
   version = "0.15.0";
 
@@ -84,20 +84,22 @@ buildDunePackage rec {
   src = fetchFromGitHub {
     owner = "inhabitedtype";
     repo = "angstrom";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-MK8o+iPGANEhrrTc1Kz9LBilx2bDPQt7Pp5P2libucI=";
   };
 
-  checkInputs = [
-    alcotest
-    ppx_let
-  ];
   buildInputs = [ ocaml-syntax-shims ];
+
   propagatedBuildInputs = [
     bigstringaf
     result
   ];
+
   doCheck = lib.versionAtLeast ocaml.version "4.05";
+  checkInputs = [
+    alcotest
+    ppx_let
+  ];
 
   meta = {
     homepage = "https://github.com/inhabitedtype/angstrom";
@@ -105,7 +107,7 @@ buildDunePackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ sternenseemann ];
   };
-}
+})
 ```
 
 Here is a second example, this time using a source archive generated with `dune-release`. It is a good idea to use this archive when it is available as it will usually contain substituted variables such as a `%%VERSION%%` field. This library does not depend on any other OCaml library and no tests are run after building it.
@@ -117,14 +119,14 @@ Here is a second example, this time using a source archive generated with `dune-
   buildDunePackage,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAtts: {
   pname = "wtf8";
   version = "1.0.2";
 
   minimalOCamlVersion = "4.02";
 
   src = fetchurl {
-    url = "https://github.com/flowtype/ocaml-wtf8/releases/download/v${version}/wtf8-v${version}.tbz";
+    url = "https://github.com/flowtype/ocaml-wtf8/releases/download/v${finalAtts.version}/wtf8-v${finalAtts.version}.tbz";
     hash = "sha256-d5/3KUBAWRj8tntr4RkJ74KWW7wvn/B/m1nx0npnzyc=";
   };
 
@@ -134,7 +136,7 @@ buildDunePackage rec {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.eqyiel ];
   };
-}
+})
 ```
 
 The build will automatically fail if two distinct versions of the same library
diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
index cc550775dd3e..55d14c68af97 100644
--- a/pkgs/build-support/ocaml/dune.nix
+++ b/pkgs/build-support/ocaml/dune.nix
@@ -8,82 +8,83 @@
   dune_3,
 }:
 
-{
-  pname,
-  version,
-  nativeBuildInputs ? [ ],
-  enableParallelBuilding ? true,
-  ...
-}@args:
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+  excludeDrvArgNames = [
+    "minimalOCamlVersion"
+    "duneVersion"
+  ];
+  extendDrvArgs =
+    finalAttrs:
+    {
+      pname,
+      version,
+      nativeBuildInputs ? [ ],
+      enableParallelBuilding ? true,
+      ...
+    }@args:
 
-let
-  Dune =
     let
-      dune-version = args.duneVersion or "3";
+      Dune =
+        let
+          dune-version = args.duneVersion or "3";
+        in
+        {
+          "1" = dune_1;
+          "2" = dune_2;
+          "3" = dune_3;
+        }
+        ."${dune-version}";
     in
-    {
-      "1" = dune_1;
-      "2" = dune_2;
-      "3" = dune_3;
-    }
-    ."${dune-version}";
-  stdenv' = args.stdenv or stdenv;
-in
 
-if args ? minimalOCamlVersion && lib.versionOlder ocaml.version args.minimalOCamlVersion then
-  throw "${pname}-${version} is not available for OCaml ${ocaml.version}"
-else
+    if args ? minimalOCamlVersion && lib.versionOlder ocaml.version args.minimalOCamlVersion then
+      throw "${pname}-${version} is not available for OCaml ${ocaml.version}"
+    else
+      {
+        name = "ocaml${ocaml.version}-${pname}-${version}";
 
-  stdenv'.mkDerivation (
-    {
-
-      inherit enableParallelBuilding;
-      dontAddStaticConfigureFlags = true;
-      configurePlatforms = [ ];
+        strictDeps = true;
 
-      buildPhase = ''
-        runHook preBuild
-        dune build -p ${pname} ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
-        runHook postBuild
-      '';
-      checkPhase = ''
-        runHook preCheck
-        dune runtest -p ${pname} ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
-        runHook postCheck
-      '';
-      installPhase = ''
-        runHook preInstall
-        dune install --prefix $out --libdir $OCAMLFIND_DESTDIR ${pname} \
-         ${
-           if lib.versionAtLeast Dune.version "2.9" then
-             "--docdir $out/share/doc --mandir $out/share/man"
-           else
-             ""
-         }
-        runHook postInstall
-      '';
+        inherit enableParallelBuilding;
+        dontAddStaticConfigureFlags = true;
+        configurePlatforms = [ ];
 
-      strictDeps = true;
+        nativeBuildInputs = [
+          ocaml
+          Dune
+          findlib
+        ]
+        ++ nativeBuildInputs;
 
-    }
-    // (builtins.removeAttrs args [
-      "minimalOCamlVersion"
-      "duneVersion"
-    ])
-    // {
+        buildPhase =
+          args.buildPhase or ''
+            runHook preBuild
+            dune build -p ${pname} ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+            runHook postBuild
+          '';
 
-      name = "ocaml${ocaml.version}-${pname}-${version}";
+        installPhase =
+          args.installPhase or ''
+            runHook preInstall
+            dune install --prefix $out --libdir $OCAMLFIND_DESTDIR ${pname} \
+             ${
+               if lib.versionAtLeast Dune.version "2.9" then
+                 "--docdir $out/share/doc --mandir $out/share/man"
+               else
+                 ""
+             }
+            runHook postInstall
+          '';
 
-      nativeBuildInputs = [
-        ocaml
-        Dune
-        findlib
-      ]
-      ++ nativeBuildInputs;
+        checkPhase =
+          args.checkPhase or ''
+            runHook preCheck
+            dune runtest -p ${pname} ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+            runHook postCheck
+          '';
 
-      meta = (args.meta or { }) // {
-        platforms = args.meta.platforms or ocaml.meta.platforms;
+        meta = (args.meta or { }) // {
+          platforms = args.meta.platforms or ocaml.meta.platforms;
+        };
       };
-
-    }
-  )
+}
