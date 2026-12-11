From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Fri, 11 Dec 2026 11:33:07 +0000
Message-ID: <600487.rc4887075499@nixpkgs.nixlore.dev>
In-Reply-To: <600487.rc4885752553@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev> <600487.rc4885752553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#discussion_r4887075499
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
> @@ -96,17 +152,17 @@ in
>                If set to `null`, tuwunel will listen on IPv4 and IPv6 localhost.
>              '';
>            };
> -          global.port = lib.mkOption {
> -            type = lib.types.listOf lib.types.port;
> -            default = [ 6167 ];
> +          global.http.listen.port = lib.mkOption {

Ugh, I don't know why the default is different.  Let's not change it now.

I'd personally leave it just a list.  I don't think there's much value in making it either a port or a list at this point.  As in, the tuwunel config format is weird in a few ways, but we don't need to make an effort to support them all.
