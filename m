From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js: build from source
Date: Tue, 21 Apr 2026 11:31:12 +0000
Message-ID: <500048.rc3117094803@nixpkgs.nixlore.dev>
In-Reply-To: <500048.rc3111201130@nixpkgs.nixlore.dev>
References: <500048@nixpkgs.nixlore.dev> <500048.rc3111201130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500048#discussion_r3117094803
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js/package.nix b/pkgs/by-name/ex/extism-js/package.nix
> @@ -1,79 +1,108 @@
> [...]
> +  passthru = {
> +    tests.simple-js = testers.runCommand {
> +      # Based on https://github.com/extism/js-pdk/tree/v1.6.0/examples/simple_js
> +      name = "${finalAttrs.pname}-simple-js-test";
> +      nativeBuildInputs = [
> +        finalAttrs.finalPackage
> +
> +        binaryen

Doesn't seem to work :thinking: The test complains `binaryen` is missing.

NixOS manual [says](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-propagatedNativeBuildInputs) the following (emphasis mine):
> The propagated equivalent of `nativeBuildInputs`. [...] For example, if package `Y` has `propagatedNativeBuildInputs = [X]`, and package `Z` has `buildInputs = [Y]`, then package `Z` will be built as if it included package `X` in its `nativeBuildInputs`. **Note that if instead, package `Z` has `nativeBuildInputs = [Y]`, then `X` will not be included at all.**

So I'm guessing that given `extism-js` is added to `nativeBuildInputs` this doesn't work.

I tried `propagatedNativeBuildInputs` on both extism-js and extism-js-core.

```diff
diff --git a/pkgs/by-name/ex/extism-js-core/package.nix b/pkgs/by-name/ex/extism-js-core/package.nix
index 96f511a314473c..a168a004e04105 100644
--- a/pkgs/by-name/ex/extism-js-core/package.nix
+++ b/pkgs/by-name/ex/extism-js-core/package.nix
@@ -57,6 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
   ];

+  propagatedNativeBuildInputs = [
+    binaryen
+  ];
+
   # io-extras v0.18.4 uses #![feature]
   env.RUSTC_BOOTSTRAP = 1;

diff --git a/pkgs/by-name/ex/extism-js/package.nix b/pkgs/by-name/ex/extism-js/package.nix
index e2c1bdca80fdd4..9cdc76054a5b9e 100644
--- a/pkgs/by-name/ex/extism-js/package.nix
+++ b/pkgs/by-name/ex/extism-js/package.nix
@@ -54,6 +54,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
+  propagatedNativeBuildInputs = [
+    binaryen
+  ];

   passthru = {
     tests.simple-js = testers.runCommand {
@@ -62,7 +65,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       nativeBuildInputs = [
         finalAttrs.finalPackage

-        binaryen
         extism-cli
         writableTmpDirAsHomeHook
       ];
```

We can make a wrapper in extism-js to add binaryen to path, but I wonder if we should.
