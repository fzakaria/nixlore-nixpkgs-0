From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Mon, 07 Sep 2026 09:46:59 +0000
Message-ID: <557765.rc3948503862@nixpkgs.nixlore.dev>
In-Reply-To: <557765.rc3911970907@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev> <557765.rc3911970907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765#discussion_r3948503862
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

Zerobyte's application configuration defaults `PORT` to `4096`, but the generated web server has its own generic listener default of `3000`.

Upstream resolves this in the production Docker image by explicitly setting `ENV PORT=4096` and exposing port `4096`. The Nix package runs the generated server directly without that container environment, so the NixOS module supplies the equivalent `PORT=4096` setting.

This is unrelated to privileged ports; port `3000` would also be permitted. The explicit setting makes the NixOS service match Zerobyte's documented production setup.
