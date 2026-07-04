From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Sat, 04 Jul 2026 14:05:39 +0000
Message-ID: <519655.rc3523311444@nixpkgs.nixlore.dev>
In-Reply-To: <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev> <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#discussion_r3523311444
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -6,8 +6,50 @@
> [...]
> +      "@json ${lib.toJSON value}"
> +    else if isNull value then
> +      "@none"
> +    else if lib.isString value then
> +      "@str ${value}"
> +    else
> +      throw "services.bazarr.settings: unsupported value type ${lib.typeOf value} at ${lib.showAttrPath name}";
> +  envAssignments = map ({ name, value }: "${envName name}=${envValue name value}") settings;

I think `envValue` should be escaped somehow
