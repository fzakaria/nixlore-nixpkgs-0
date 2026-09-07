From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Mon, 07 Sep 2026 09:44:35 +0000
Message-ID: <557765.rc3948486150@nixpkgs.nixlore.dev>
In-Reply-To: <557765.rc3947913573@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev> <557765.rc3947913573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765#discussion_r3948486150
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zerobyte.nix b/nixos/modules/services/web-apps/zerobyte.nix
> @@ -0,0 +1,238 @@
> [...]
> +      description = "Whether to open the firewall for the Zerobyte web interface.";
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.zerobyte.settings = {
> +      NODE_ENV = lib.mkDefault "production";
> +      # Nitro binds to all interfaces when HOST is unset and defaults to port

Nitro is the server toolkit Zerobyte uses through `nitro/vite` to build the production server at `.output/server/index.mjs`.

The Nix comment should not require knowledge of this implementation detail, so I reworded it to refer to the generated web server instead.
