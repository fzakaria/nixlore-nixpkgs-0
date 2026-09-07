From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Mon, 07 Sep 2026 07:58:16 +0000
Message-ID: <557765.rc3947655501@nixpkgs.nixlore.dev>
In-Reply-To: <557765.rc3911970907@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev> <557765.rc3911970907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765#discussion_r3947655501
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zerobyte.nix b/nixos/modules/services/web-apps/zerobyte.nix
> @@ -0,0 +1,232 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.zerobyte.settings = {
> +      NODE_ENV = lib.mkDefault "production";
> +      HOST = lib.mkDefault "127.0.0.1";
> +      PORT = lib.mkDefault 4096;

Yes, an unset HOST makes Nitro/srvx listen on all network interfaces. I added a comment explaining why the module intentionally defaults to 127.0.0.1.

My wording about port 4096 was unclear. Port 3000 does not require root permissions. Zerobyte's application configuration and production container use port 4096, while Nitro's HTTP listener independently defaults to 3000 when PORT is unset. The NixOS VM test confirmed this behavior. Keeping PORT = 4096 makes the module match Zerobyte's documented production setup and prevents the application and listener defaults from disagreeing.
