From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `__structuredAttrs`
Date: Wed, 15 Apr 2026 16:43:00 +0000
Message-ID: <509970.rc3088002652@nixpkgs.nixlore.dev>
In-Reply-To: <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
References: <509970@nixpkgs.nixlore.dev> <509970.patch.4683c143f348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509970#discussion_r3088002652
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -511,6 +511,31 @@ If set to `true`, `stdenv` will pass specific flags to `make` and other build to
> [...]
> +
> +{file}`.attrs.json` contains the (other) derivation attributes serialised into JSON format.
> +
> +{file}`.attrs.sh` contains all parameters that are at most one level deep, with Nix lists being converted to Bash arrays and Nix attribute sets to Bash associative arrays.
> +
> +This means that attributes intended as environment variables needed for the build process *must* be added to the {option}`env` attribute.
> +
> +::: {.warning}

Nit: `warning` feels slightly off to me. We are informing, not warning; at least in my interpretation.

Looking at https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#admonitions we can choose from:
- `caution`
- `important`
- `note`
- `tip`
- `warning`
- `example`

Here, I wonder if `important` is best?
