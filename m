From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hylafax: Refine descriptions for Hylafax options
Date: Wed, 23 Sep 2026 16:35:43 +0000
Message-ID: <565913.rc4084844748@nixpkgs.nixlore.dev>
In-Reply-To: <565913.patch.f8a5dde82e44@nixpkgs.nixlore.dev>
References: <565913@nixpkgs.nixlore.dev> <565913.patch.f8a5dde82e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565913#discussion_r4084844748
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hylafax/options.nix b/nixos/modules/services/networking/hylafax/options.nix
> @@ -199,23 +199,22 @@ in
> [...]
> -        ```
> +        Example shown below permits access for all users.
>          Note that host-based access can be controlled with
>          {option}`config.systemd.sockets.hylafax-hfaxd.listenStreams`;
> -        by default, only 127.0.0.1 is permitted to connect.
> +        by default, only `127.0.0.1` is permitted to connect.
> +      '';
> +      example = literalExpression ''

The option is `type=path;`, so this doesn't work as example. The "example" you move here is actually a proposal for a separate statement in `configuration.nix` (or in another module for the system configuration) that creates a proper file in `/etc/hosts.hfaxd`. It should better stay in the description.
