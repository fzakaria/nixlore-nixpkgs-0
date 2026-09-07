From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Mon, 07 Sep 2026 11:39:28 +0000
Message-ID: <557765.rc3949358830@nixpkgs.nixlore.dev>
In-Reply-To: <557765.rc3948832998@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev> <557765.rc3948832998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765#discussion_r3949358830
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zerobyte.nix b/nixos/modules/services/web-apps/zerobyte.nix
> @@ -0,0 +1,238 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.zerobyte.settings = {
> +      NODE_ENV = lib.mkDefault "production";
> +      # The generated web server binds to all interfaces and port 3000 when
> +      # these are unset. Use loopback and match upstream's production container.

Agreed. I changed the comment to name `127.0.0.1` directly, say that port `4096` matches upstream, and link to the upstream Dockerfile.
