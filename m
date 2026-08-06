From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kener,nixos/kener: init at 4.1.2, init module
Date: Thu, 06 Aug 2026 12:19:46 +0000
Message-ID: <549506.rc3728692166@nixpkgs.nixlore.dev>
In-Reply-To: <549506.patch.dd959a04269a@nixpkgs.nixlore.dev>
References: <549506@nixpkgs.nixlore.dev> <549506.patch.dd959a04269a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549506#discussion_r3728692166
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/kener.nix b/nixos/modules/services/monitoring/kener.nix
> @@ -0,0 +1,146 @@
> [...]
> +
> +      redis = {
> +        createLocally = lib.mkOption {
> +          description = ''
> +            Whether to configure a local Redis server for Kener.
> +            The connection is performed via Unix sockets by default,
> +            but that can be changed by configuring {option}`${opt.redis.host}` and {option}`${opt.redis.port}`.
> +          '';

I think createLocally should always use the unix socket, imo it doesn't ever make sense to use createLocally and not use a unix socket.
