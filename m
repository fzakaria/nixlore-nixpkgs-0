From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.licenses.helpers: handle string and list licenses correctly
Date: Thu, 15 Oct 2026 12:51:55 +0000
Message-ID: <574361.rc4283169885@nixpkgs.nixlore.dev>
In-Reply-To: <574361.rc4282695915@nixpkgs.nixlore.dev>
References: <574361@nixpkgs.nixlore.dev> <574361.rc4282695915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574361#discussion_r4283169885
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -6,10 +6,23 @@ let
> [...]
> +  inherit (lib.licenses) mkLicense;
> +
>    handleComplexProperty =
>      evaluateSubProperty: AND: OR: license:
> -    if license.licenseType == "compound" then
> +    if isList license then
> +      AND evaluateSubProperty license
> +    else if isString license then

Re-added the comment, hope that they are soon gone for good just waiting on https://github.com/NixOS/cabal2nix/pull/677 tobe merged for that.
