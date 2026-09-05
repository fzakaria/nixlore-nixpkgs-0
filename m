From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Sat, 05 Sep 2026 20:58:43 +0000
Message-ID: <557765.rc3942038631@nixpkgs.nixlore.dev>
In-Reply-To: <557765.rc3911970907@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev> <557765.rc3911970907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765#discussion_r3942038631
X-GitHub-Login: doronbehar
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

> * HOST = "127.0.0.1" remains as an intentional secure override; upstream otherwise permits external binding.

You mean, it defaults to `0.0.0.0`? You should justify this security concern in a Nix comment in the service file.

> * PORT = 4096 remains because the VM test demonstrated that the packaged executable listens on 3000 when unset. Therefore, it does not have the required 4096 executable default.

What is the required 4096 executable default? You mean that using port `3000` requires root permissions? I am pretty sure it is allowed by default.
