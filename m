From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agorakit: fix composerVendor hash
Date: Wed, 31 Dec 2025 18:07:40 +0000
Message-ID: <475448.rc2655734587@nixpkgs.nixlore.dev>
In-Reply-To: <475448.patch.b917cb93ab63@nixpkgs.nixlore.dev>
References: <475448@nixpkgs.nixlore.dev> <475448.patch.b917cb93ab63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475448#discussion_r2655734587
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
> @@ -27,7 +27,7 @@ php82.buildComposerProject2 (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  vendorHash = "sha256-cg9OIBvWX69yU6U6Ag/T3jScG2OUdpTqc+KwP6VyUHo=";
> +  vendorHash = "sha256-3Kxuvmb3eZN3ChW59b5rITgCe4NqPHIBHau1PBmxPis=";

I was confused for a bit, because I tried building this from the latest master and I got a totally different hash:

```shellSession
Cleaning up Composer 'bin' directory (will be regenerated during install).
Finished phase: composerVendorBuildHook
buildPhase completed in 35 seconds
Running phase: checkPhase
Running phase: composerVendorCheckHook
Finished phase: composerVendorCheckHook
Running phase: installPhase
Running phase: composerVendorInstallHook
Preserving Composer vendor directory from 'vendor'...
Finished phase: composerVendorInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/cjnd8z1q8m92avzmkbqycgcyk8szc4bk-agorakit-composer-vendor-1.11
checking for references to /build/ in /nix/store/cjnd8z1q8m92avzmkbqycgcyk8szc4bk-agorakit-composer-vendor-1.11...
error: hash mismatch in fixed-output derivation '/nix/store/6pdd147nwqp4p6m77sn5b0c8bbvnrs28-agorakit-composer-vendor-1.11.drv':
         specified: sha256-3Kxuvmb3eZN3ChW59b5rITgCe4NqPHIBHau1PBmxPis=
            got:    sha256-0tHssKj6yRMjbYGqtcqD67V55dUIStAzth8aemPYSS0=
error: build of resolved derivation '/nix/store/6pdd147nwqp4p6m77sn5b0c8bbvnrs28-agorakit-composer-vendor-1.11.drv' failed
error: Cannot build '/nix/store/0wshqi5c1gm7v8zwm9vwz8pi9xmp5327-agorakit-1.11.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/id9aar67yjh691bb13s04zlc1aghv0v0-agorakit-1.11
```

Investigating the `composerVendorBuildHook`, I see that it failed to download some dependencies:

```shellSession
  - Downloading zbateson/mail-mime-parser (3.0.3)
    Failed to download voku/portable-ascii from dist: curl error 28 while downloading https://codeload.github.com/voku/portable-ascii/legacy.zip/b1d923f88091c6bf09699efcd7c8a1b1bfd7351d: Connection timed out after 10000 milliseconds
    Now trying to download from source
    Failed to download symfony/polyfill-php80 from dist: curl error 28 while downloading https://codeload.github.com/symfony/polyfill-php80/legacy.zip/60328e362d4c2c802a54fcbf04f9d3fb892b4cf8: Connection timed out after 10000 milliseconds
    Now trying to download from source
    Failed to download symfony/polyfill-mbstring from dist: curl error 28 while downloading https://codeload.github.com/symfony/polyfill-mbstring/legacy.zip/85181ba99b2345b0ef10ce42ecac37612d9fd341: Connection timed out after 10008 milliseconds
    Now trying to download from source
    Failed to download symfony/polyfill-ctype from dist: curl error 28 while downloading https://codeload.github.com/symfony/polyfill-ctype/legacy.zip/a3cc8b044a6ea513310cbd48ef7333b384945638: Connection timed out after 10007 milliseconds
    Now trying to download from source
    Failed to download vlucas/phpdotenv from dist: curl error 28 while downloading https://codeload.github.com/vlucas/phpdotenv/legacy.zip/a59a13791077fe3d44f90e7133eb68e7d22eaff2: Connection timed out after 10007 milliseconds
    Now trying to download from source
    Failed to download tijsverkoyen/css-to-inline-styles from dist: curl error 28 while downloading https://codeload.github.com/tijsverkoyen/CssToInlineStyles/legacy.zip/0d72ac1c00084279c1816675284073c5a337c20d: Connection timed out after 10007 milliseconds
    Now trying to download from source
    Failed to download php-http/discovery from dist: curl error 28 while downloading https://codeload.github.com/php-http/discovery/legacy.zip/82fe4c73ef3363caed49ff8dd1539ba06044910d: Connection timed out after 10005 milliseconds
    Now trying to download from source
    Failed to download phpoption/phpoption from dist: curl error 28 while downloading https://codeload.github.com/schmittjoh/php-option/legacy.zip/e3fac8b24f56113f7cb96af14958c0dd16330f54: Connection timed out after 10005 milliseconds
    Now trying to download from source
  - Installing php-http/discovery (1.20.0): Cloning 82fe4c73ef
The "php-http/discovery" plugin was not loaded as plugins are disabled.
```

Since this doesn't actually fail the build, the conflict could easily go undetected, depending on the reliability of dependency fetching. This said, rebuilding again, I don't get such errors and I get the same hash as this PR.

I haven't investigated further, so this is just my best guess at the moment.
