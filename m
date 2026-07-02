From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.meta-types: add binary either/both combinators
Date: Thu, 02 Jul 2026 04:40:56 +0000
Message-ID: <537659.rc3510508181@nixpkgs.nixlore.dev>
In-Reply-To: <537659.r4614515754@nixpkgs.nixlore.dev>
References: <537659@nixpkgs.nixlore.dev> <537659.r4614515754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537659#discussion_r3510508181
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -704,11 +704,14 @@ let
>        };
>  
>    applyModuleArgsIfFunction =
> -    key: f: args@{ config, ... }: if isFunction f then applyModuleArgs key f args else f;
> +    key: f: args:

This is dropping implicit validation of `args` (it's validating that `config` exists).
