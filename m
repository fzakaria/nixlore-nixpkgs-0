From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy: add setting resolveLocalQueries
Date: Wed, 30 Sep 2026 08:04:55 +0000
Message-ID: <468239.rc4142264139@nixpkgs.nixlore.dev>
In-Reply-To: <468239.patch.cded70c4d3f8@nixpkgs.nixlore.dev>
References: <468239@nixpkgs.nixlore.dev> <468239.patch.cded70c4d3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468239#discussion_r4142264139
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy.nix b/nixos/modules/services/networking/dnscrypt-proxy.nix
> @@ -79,11 +79,19 @@ in
> [...]
> +      '';
> +    };
>    };
>  
>    config = lib.mkIf cfg.enable {
>  
> -    networking.nameservers = lib.mkDefault [ "127.0.0.1" ];
> +    networking.nameservers = lib.optional cfg.resolveLocalQueries "127.0.0.1";

```suggestion
    networking.nameservers = lib.mkIf cfg.resolveLocalQueries (lib.mkDefault [ "127.0.0.1" ]);
```
This keeps today's behaviour, where a user-set `networking.nameservers` (including `[ ]`) replaces 127.0.0.1, and still adds the `resolveLocalQueries = false` opt-out. See the table in the review.
