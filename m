From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] invoiceplane: 1.6.2 -> 1.6.3
Date: Mon, 11 Aug 2025 16:50:22 +0000
Message-ID: <431713.rc2267418154@nixpkgs.nixlore.dev>
In-Reply-To: <431713.patch.a55403d20fbf@nixpkgs.nixlore.dev>
References: <431713@nixpkgs.nixlore.dev> <431713.patch.a55403d20fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431713#discussion_r2267418154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
> @@ -49,12 +48,9 @@ php.buildComposerProject2 (finalAttrs: {
> [...]
>    offlineCache = fetchYarnDeps {
>      inherit (finalAttrs) src patches;
> -    hash = "sha256-qAm4HnZwfwfjv7LqG+skmFLTHCSJKWH8iRDWFFebXEs=";
> +    hash = "sha256-0fPdxOIeQBTulPUxHtaQylm4jevQTONSN1bChqbGbGs=";
>    };
>  
> -  # Upstream composer.json file is missing the name, description and license fields
> -  composerStrictValidation = false;

Seems to still not be quiet right 😅 

```
Generating optimized autoload files
Finished composerVendorBuildHook
Running phase: checkPhase
Executing composerVendorCheckHook
ERROR: composer files validation failed
The validation of the composer.json failed.
Make sure that the file composer.json is valid.
To address the issue efficiently, follow one of these steps:
  1. File an issue in the project's issue tracker with detailed information, and apply any available remote patches as a temporary solution (with fetchpatch).
  2. If an immediate fix is needed or if reporting upstream isn't suitable, develop a temporary local patch.
This check is blocking, set the attribute composerStrictValidation to false to make it not blocking.
error: builder for '/nix/store/azbkpnwcm01a54vyarwm9nh68qv0vdz2-invoiceplane-composer-vendor-1.6.3.drv' failed with exit code 1;
```
