From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Fri, 05 Jun 2026 10:55:44 +0000
Message-ID: <514575.rc3362166149@nixpkgs.nixlore.dev>
In-Reply-To: <514575.rc3355094835@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.rc3355094835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3362166149
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -366,7 +364,7 @@ It is highly recommended to use a pinned version of pnpm (i.e., `pnpm_9` or `pnp
>  +let
>  +  # Optionally override pnpm to use a custom nodejs version
>  +  # Make sure that the same nodejs version is referenced in nativeBuildInputs
> -+  # pnpm = pnpm_10.override { nodejs = nodejs-slim_22; };
> ++  # pnpm = pnpm_10.override { nodejs-slim = nodejs-slim_22; };

You can add `nodejs = nodejs-slim` in the outer `callPackage`. In this case a comment would be nice in the main pnpm file that this is not the top level `nodejs` but `nodejs-slim`:

```diff
diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index fa7c4bd0e3a3..8dead4795f99 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   callPackage,
+  nodejs-slim,
 }:
 let
   inherit (lib) mapAttrs' nameValuePair;
@@ -31,7 +32,7 @@ let
     };
   };
 
-  callPnpm = variant: callPackage ./generic.nix { inherit (variant) version hash; };
+  callPnpm = variant: callPackage ./generic.nix { inherit (variant) version hash; nodejs = nodejs-slim; };
 
   mkPnpm = versionSuffix: variant: nameValuePair "pnpm_${versionSuffix}" (callPnpm variant);
 in
diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index a0d08a21d972..5fe5eb6443d5 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -6,7 +6,8 @@
   pnpmConfigHook,
   fetchurl,
   installShellFiles,
-  nodejs-slim,
+  # this is called with `nodejs = nodejs-slim` to keep the override interface stable
+  nodejs,
   testers,
   buildPackages,
   bashNonInteractive,
@@ -30,7 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
-    nodejs-slim
+    nodejs
   ];
 
   buildInputs = [
```
