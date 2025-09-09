From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Tue, 09 Sep 2025 14:52:12 +0000
Message-ID: <435249.rc2333908716@nixpkgs.nixlore.dev>
In-Reply-To: <435249.rc2314176499@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev> <435249.rc2314176499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#discussion_r2333908716
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
> @@ -139,15 +116,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      name = "meson-tests";
> +      repo = "meson-tests";
> +      owner = "muon-build";
> +      rev = "db92588773a24f67cda2f331b945825ca3a63fa7";
> +      hash = "sha256-z4Fc1lr/m2MwIwhXJwoFWpzeNg+udzMxuw5Q/zVvpSM=";
> +    };
> +  };
> +  passthru.updateScript = callPackage ./update.nix { };

Would you be okay with renaming it to `passthru.srcsAttrs` or similar
and keeping `srcs = attrValues finalAttrs.srcsAttrs`?

This could allow for something like
```patch
--- a/pkgs/by-name/mu/muon/package.nix
+++ b/pkgs/by-name/mu/muon/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "muon" + lib.optionalString embedSamurai "-embedded-samurai";
   version = "0.5.0";

-  srcs = builtins.attrValues finalAttrs.passthru.srcs;
+  srcs = builtins.attrValues (lib.filterAttrs (_: v: v.use) finalAttrs.srcsAttrs);

   sourceRoot = "muon-src";

@@ -162,13 +162,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';

-  passthru.srcs = {
+  passthru.srcsAttrs = {
     muon-src = fetchFromSourcehut {
       name = "muon-src";
       owner = "~lattis";
       repo = "muon";
       tag = finalAttrs.version;
       hash = "sha256-bWEYWUD+GK8R3yVnDTnzFWmm4KAuVPI+1yMfCXWcG/A=";
+      passthru.use = true;
     };
     meson-docs = fetchFromGitHub {
       name = "meson-docs";
@@ -176,6 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "muon-build";
       rev = "1017b3413601044fb41ad04977445e68a80e8181";
       hash = "sha256-aFpyJFIqybLNKhm/kyfCjYylj7DE6muI1+OUh4Cq4WY=";
+      passthru.use = buildDocs;
     };
     meson-tests = fetchFromGitHub {
       name = "meson-tests";
@@ -183,6 +185,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "muon-build";
       rev = "db92588773a24f67cda2f331b945825ca3a63fa7";
       hash = "sha256-z4Fc1lr/m2MwIwhXJwoFWpzeNg+udzMxuw5Q/zVvpSM=";
+      passthru.use = runTests;
     };
   };
```
to only download the required sources.
