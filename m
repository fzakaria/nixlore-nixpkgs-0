From: "ernestoittig" <ernestoittig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add machine-learning.{host,port} options
Date: Mon, 30 Nov 2026 01:21:01 +0000
Message-ID: <595291.rc4734131012@nixpkgs.nixlore.dev>
In-Reply-To: <595291.rc4733856950@nixpkgs.nixlore.dev>
References: <595291@nixpkgs.nixlore.dev> <595291.rc4733856950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595291#discussion_r4734131012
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

Would this suffice?
```diff
+          # The host may be "" (representing all interfaces), in which case we
+          # should replace it with localhost to form a valid URL
```
