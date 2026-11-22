From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: disallow references to check inputs
Date: Sun, 22 Nov 2026 12:05:55 +0000
Message-ID: <588399.c7078873621@nixpkgs.nixlore.dev>
In-Reply-To: <588399@nixpkgs.nixlore.dev>
References: <588399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588399#issuecomment-7078873621
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently breaks in the following scenario:

Given are packages A, B, C, and P

- C depends on B depends on A
- B also depends on P and propagates it
- C also depends on P as a check input

Currently C will fail to build if it links P, but that should be valid. The point of propagation is to allow linking transitive dependencies. An example for this failure mode is `perlPackages.libwwwperl` (or, presumably, a lot of perl/python or other script languages making extensive use of propagation).

With the following patch, at least `perlPackages.libwwwperl` succeeds, i'll continue building more stuff though:
```diff
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 2199be31cf47..0d3d54fba2a8 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -870,8 +870,18 @@ let
             let
               attrsOutputChecks = makeOutputChecks attrs;
               attrsOutputChecksFiltered = filterAttrs (_: v: v != null) attrsOutputChecks;
-              checkInputs' = checkInputs ++ nativeCheckInputs;
-              installCheckInputs' = installCheckInputs ++ nativeInstallCheckInputs;
+              inputsPropagatedByDeps = concatLists (
+                map (p: p.propagatedBuildInputs or [ ]) (propagatedBuildInputs ++ buildInputs)
+              );
+              nativeInputsPropagatedByDeps = concatLists (
+                map (p: p.propagatedNativeBuildInputs or [ ]) (propagatedNativeBuildInputs ++ nativeBuildInputs)
+              );
+              checkInputs' =
+                (subtractLists inputsPropagatedByDeps checkInputs)
+                ++ (subtractLists nativeInputsPropagatedByDeps nativeCheckInputs);
+              installCheckInputs' =
+                (subtractLists inputsPropagatedByDeps installCheckInputs)
+                ++ (subtractLists nativeInputsPropagatedByDeps nativeInstallCheckInputs);
               anyDisallowedCheckInputs = doCheck && checkInputs' != [ ];
               anyDisallowedInstallCheckInputs = doInstallCheck && installCheckInputs' != [ ];
             in
```
