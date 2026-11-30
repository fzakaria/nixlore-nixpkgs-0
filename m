From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add machine-learning.{host,port} options
Date: Mon, 30 Nov 2026 20:23:09 +0000
Message-ID: <595291.rc4744991089@nixpkgs.nixlore.dev>
In-Reply-To: <595291.rc4733856950@nixpkgs.nixlore.dev>
References: <595291@nixpkgs.nixlore.dev> <595291.rc4733856950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595291#discussion_r4744991089
X-GitHub-Login: dotlambda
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

Actually, I'm a little worried about this thinking about it again. What if someone sets
```nix
services.immich.machine-learning.host = "0.0.0.0"
```
?
