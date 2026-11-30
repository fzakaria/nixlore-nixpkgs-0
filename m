From: "ernestoittig" <ernestoittig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add machine-learning.{host,port} options
Date: Mon, 30 Nov 2026 23:38:44 +0000
Message-ID: <595291.rc4747067518@nixpkgs.nixlore.dev>
In-Reply-To: <595291.rc4733856950@nixpkgs.nixlore.dev>
References: <595291@nixpkgs.nixlore.dev> <595291.rc4733856950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595291#discussion_r4747067518
X-GitHub-Login: ernestoittig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -414,7 +429,9 @@ in
>          IMMICH_HOST = cfg.host;
>          IMMICH_PORT = toString cfg.port;
>          IMMICH_MEDIA_LOCATION = cfg.mediaLocation;
> -        IMMICH_MACHINE_LEARNING_URL = "http://localhost:3003";
> +        IMMICH_MACHINE_LEARNING_URL = "http://${
> +          if cfg.machine-learning.host == "" then "localhost" else cfg.machine-learning.host

> Actually, I'm a little worried about this thinking about it again. What if someone sets
> 
> ```nix
> services.immich.machine-learning.host = "0.0.0.0"
> ```
> 
> ?

I did a quick test on Linux and it seems that NodeJS's fetch will route 0.0.0.0 to localhost, although it sounds like something that could change in the future. I don't have a Darwin system available to try it.

As to why one would want this, the VPN thing makes sense, but I was imagining something to do with containers or microvms. Either way, this is not my use case but I added it because I felt it made sense to accompany a "port" option with a "host" option.
