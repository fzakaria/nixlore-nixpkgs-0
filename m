From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Mon, 22 Sep 2025 14:46:38 +0000
Message-ID: <444257.rc2368800524@nixpkgs.nixlore.dev>
In-Reply-To: <444257.rc2365699970@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev> <444257.rc2365699970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#discussion_r2368800524
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -42,6 +47,13 @@ let
> [...]
>        mkCoqDerivation = lib.makeOverridable (callPackage ../build-support/coq { });
>  
> +      coq = coq.overrideAttrs (oldAttrs: {
> +        passthru = (oldAttrs.passthru or { }) // {
> +          pkgs = coqPackages;
> +          inherit withPackages withPackages';
> +        };
> +      });

1. Putting pkgs on the executable package is an anti-pattern because it doesn't splice correctly (#211340), I haven't thought too closely about the splicing implications of this PR yet, but I would say it is probably recommended not to do so
2. I've not looked at the coq derivation and I would call it "a bit weird", it should just hook into the `callPackages` fixpoint.
3. Isn't it part of `coqPackages`/`rocqPackages`? 

Take a look at this diff, it may need some massaging but I think it's doable. The reason I poke at this is I am currently going through different theorm proving packages to improve them and Coq is on the list. Attaching new attributes in the top-level derivation is a bit unexpected so it would be nice if it wasn't. 

```diff
diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index c58c52007b..786c19ce83 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -135,11 +135,21 @@
     ++ lib.optional (!coqAtLeast "8.10") ocamlPackages.camlp5
     ++ lib.optional (!coqAtLeast "8.13") ocamlPackages.num
     ++ lib.optional (coqAtLeast "8.13") ocamlPackages.zarith;
-  self = stdenv.mkDerivation {
+in
+stdenv.mkDerivation (
+  finalAttrs:
+  {
     pname = "coq";
     inherit (fetched) version src;
 
     passthru = {
+      withPackages =
+        f:
+        (callPackage ./with-packages.nix {
+          coq = finalAttrs.finalPackage;
+          stdlib = rocqPackages.stdlib;
+        })
+          (f: rocqPackages);
       inherit coq-version;
       inherit ocamlPackages ocamlNativeBuildInputs;
       inherit ocamlPropagatedBuildInputs;
@@ -153,9 +163,9 @@
       rocqPackages = lib.optionalAttrs (coqAtLeast "8.21") rocqPackages;
       emacsBufferSetup = pkgs: ''
         ; Propagate coq paths to children
-        (inherit-local-permanent coq-prog-name "${self}/bin/coqtop")
-        (inherit-local-permanent coq-dependency-analyzer "${self}/bin/coqdep")
-        (inherit-local-permanent coq-compiler "${self}/bin/coqc")
+        (inherit-local-permanent coq-prog-name "${finalAttrs.finalPackage}/bin/coqtop")
+        (inherit-local-permanent coq-dependency-analyzer "${finalAttrs.finalPackage}/bin/coqdep")
+        (inherit-local-permanent coq-compiler "${finalAttrs.finalPackage}/bin/coqc")
         ; If the coq-library path was already set, re-set it based on our current coq
         (when (fboundp 'get-coq-library-directory)
           (inherit-local-permanent coq-library-directory (get-coq-library-directory))
@@ -220,7 +230,11 @@
         [ ocamlPackages.lablgtk ]
     );
 
-    propagatedBuildInputs = ocamlPropagatedBuildInputs;
+    propagatedBuildInputs =
+      ocamlPropagatedBuildInputs
+      ++ lib.optionals (coqAtLeast "8.21") [
+        rocqPackages.rocq-core
+      ];
 
     postPatch = ''
       UNAME=$(type -tp uname)
@@ -317,21 +331,29 @@
         Zimmi48
       ];
       platforms = platforms.unix;
-      mainProgram = "coqide";
+      mainProgram = if buildIde then "coqide" else "coqtop";
     };
-  };
-in
-if coqAtLeast "8.21" then
-  self.overrideAttrs (o: {
-    # coq-core is now a shim for rocq
-    propagatedBuildInputs = o.propagatedBuildInputs ++ [
-      rocqPackages.rocq-core
-    ];
+  }
+  // (lib.optionalAttrs (coqAtLeast "8.17") {
+    buildPhase = ''
+      runHook preBuild
+      make dunestrap
+      dune build -p coq-core,coq-stdlib,coqide-server${lib.optionalString buildIde ",coqide"} -j $NIX_BUILD_CORES
+      runHook postBuild
+    '';
+    installPhase = ''
+      runHook preInstall
+      dune install --prefix $out coq-core coq-stdlib coqide-server${lib.optionalString buildIde " coqide"}
+      runHook postInstall
+    '';
+  })
+  // (lib.optionalAttrs (coqAtLeast "8.21") {
     buildPhase = ''
       runHook preBuild
       dune build -p coq-core,coqide-server${lib.optionalString buildIde ",rocqide"} -j $NIX_BUILD_CORES
       runHook postBuild
     '';
+
     installPhase = ''
       runHook preInstall
       dune install --prefix $out coq-core coqide-server${lib.optionalString buildIde " rocqide"}
@@ -345,19 +367,4 @@
       runHook postInstall
     '';
   })
-else if coqAtLeast "8.17" then
-  self.overrideAttrs (_: {
-    buildPhase = ''
-      runHook preBuild
-      make dunestrap
-      dune build -p coq-core,coq-stdlib,coqide-server${lib.optionalString buildIde ",coqide"} -j $NIX_BUILD_CORES
-      runHook postBuild
-    '';
-    installPhase = ''
-      runHook preInstall
-      dune install --prefix $out coq-core coq-stdlib coqide-server${lib.optionalString buildIde " coqide"}
-      runHook postInstall
-    '';
-  })
-else
-  self
+)

```
