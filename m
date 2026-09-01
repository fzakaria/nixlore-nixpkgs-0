From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Tue, 01 Sep 2026 20:46:07 +0000
Message-ID: <550046.rc3908287013@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.24673210d004@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.24673210d004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3908287013
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/greenlight.nix b/nixos/modules/services/web-apps/greenlight.nix
> @@ -0,0 +1,574 @@
> [...]
> +        type = lib.types.bool;
> +        default = true;
> +      };
> +
> +      host = lib.mkOption {
> +        description = "The redis host Greenlight will connect to.";
> +        type = lib.types.str;
> +        default = config.services.redis.servers.greenlight.unixSocket;

i think the redis.servers.greenlight attr will only exist if create locally is set to true, this could raise a error?
