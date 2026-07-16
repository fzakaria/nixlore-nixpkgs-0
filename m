From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: resolveLocalQueries with resolved
Date: Thu, 16 Jul 2026 22:24:37 +0000
Message-ID: <539991.rc3599332981@nixpkgs.nixlore.dev>
In-Reply-To: <539991.rc3597143142@nixpkgs.nixlore.dev>
References: <539991@nixpkgs.nixlore.dev> <539991.rc3597143142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539991#discussion_r3599332981
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -276,6 +276,7 @@ in
>        resolvconf = {
>          useLocalResolver = mkDefault true;
>        };
> +      nameservers = lib.mkBefore ([ "127.0.0.1" ] ++ (optional config.networking.enableIPv6 "::1"));

I think that is alright, given that it is the default value already.
