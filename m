From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: fix overrideAttrs working as expect with hash
Date: Sat, 08 Nov 2025 06:29:04 +0000
Message-ID: <459487.rc2506322782@nixpkgs.nixlore.dev>
In-Reply-To: <459487.patch.f722841e75d2@nixpkgs.nixlore.dev>
References: <459487@nixpkgs.nixlore.dev> <459487.patch.f722841e75d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459487#discussion_r2506322782
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -261,6 +261,14 @@ lib.extendMkDerivation {
> [...]
>  
> +      # Make overrideAttrs behave as expected
> +      inherit
> +        hash
> +        sha1
> +        sha256
> +        sha512
> +        ;

This could be done from the `excludeDrvArgNames` side, as we don't need them to be present all the time.

```suggestion
```
