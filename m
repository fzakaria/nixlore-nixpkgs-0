From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] easytier: 2.6.4 -> 2.7.0
Date: Wed, 21 Oct 2026 10:13:22 +0000
Message-ID: <575504.rc4335580206@nixpkgs.nixlore.dev>
In-Reply-To: <575504.patch.c0cff2bb1329@nixpkgs.nixlore.dev>
References: <575504@nixpkgs.nixlore.dev> <575504.patch.c0cff2bb1329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575504#discussion_r4335580206
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/easytier.nix b/nixos/modules/services/networking/easytier.nix
> @@ -134,7 +134,10 @@ let
>              except `hostname` will be ignored. Valid formats are:
> 
>              - full uri for custom server: `udp://example.com:22020/<token>`
> -            - username only for official server: `<token>`
> +
> +            A full URL is mandatory: the bare-token (`<token>`) shorthand that
> +            earlier EasyTier versions accepted for the official server was
> +            removed in EasyTier 2.7.0.

Could you add 26.11 release notes for the breaking config changes? In particular, the config-server URL and WireGuard portal migration.

Upstream [#2670](https://github.com/EasyTier/EasyTier/issues/2670) reports that previously accepted config files may fail to start with 2.7.0 due to stricter flag parsing. Please document this upgrade risk as well.
