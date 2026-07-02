From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.meta-types: add binary either/both combinators
Date: Thu, 02 Jul 2026 05:11:07 +0000
Message-ID: <537659.rc3510614865@nixpkgs.nixlore.dev>
In-Reply-To: <537659.rc3510508181@nixpkgs.nixlore.dev>
References: <537659@nixpkgs.nixlore.dev> <537659.rc3510508181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537659#discussion_r3510614865
X-GitHub-Login: llakala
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

Do note that this check is already in `applyModuleArgs`. There is still a difference in behavior, but it's only for modules that _aren't_ functions, and therefore never go through `applyModuleArgs`.
