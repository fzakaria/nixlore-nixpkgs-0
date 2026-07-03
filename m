From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Fri, 03 Jul 2026 12:52:00 +0000
Message-ID: <512046.rc3519954689@nixpkgs.nixlore.dev>
In-Reply-To: <512046.patch.68692e0f3ee9@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev> <512046.patch.68692e0f3ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#discussion_r3519954689
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
> @@ -0,0 +1,559 @@
> [...]
> +          };
> +
> +          FUNKWHALE_HOSTNAME = lib.mkOption {
> +            type = lib.types.str;
> +            example = "mypod.audio";
> +            description = "Hostname of your Funkwhale pod.";
> +          };
> +          FUNKWHALE_PROTOCOL = lib.mkOption {

I overlooked that this needs to be configured for https (my bad), and was really confused by the CSRF errors ^^'
Adding an assertion to catch this would be neat:
`cfg.configureNginx && (vHost.forceSSL || vHost.onlySSL) -> cfg.FUNKWHALE_PROTOCOL == "https"`
