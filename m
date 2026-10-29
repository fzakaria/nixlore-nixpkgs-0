From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage,fetchNpmDeps: customization/override improvements
Date: Thu, 29 Oct 2026 18:53:20 +0000
Message-ID: <547157.rc4416586845@nixpkgs.nixlore.dev>
In-Reply-To: <547157.rc3836829387@nixpkgs.nixlore.dev>
References: <547157@nixpkgs.nixlore.dev> <547157.rc3836829387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547157#discussion_r4416586845
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -12,15 +12,10 @@ lib.extendMkDerivation {
>  
>    extendDrvArgs =
>      finalAttrs:
> +    let
> +      name = finalAttrs.name or "${finalAttrs.pname}-${finalAttrs.version}";
> +    in

I just tried referencing `finalAttrs.name` directly, but it seems like finalAttrs does not provide `name` unless it is set explicitly.
