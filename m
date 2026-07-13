From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] backrest.services.default: init
Date: Mon, 13 Jul 2026 00:45:21 +0000
Message-ID: <541020.rc3567483065@nixpkgs.nixlore.dev>
In-Reply-To: <541020.patch.85c000dd170b@nixpkgs.nixlore.dev>
References: <541020@nixpkgs.nixlore.dev> <541020.patch.85c000dd170b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541020#discussion_r3567483065
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/backrest/modular-service.nix b/nixos/tests/backrest/modular-service.nix
> @@ -0,0 +1,49 @@
> [...]
> +      systemd.services.backrest.preStart = ''
> +        mkdir -p /var/lib/backrest
> +        cp ${./config.json} /var/lib/backrest/config.json
> +        chmod 644 /var/lib/backrest/config.json
> +      '';
> +      networking.firewall.allowedTCPPorts = [ 9898 ];
> +    };
> +

We can test backrest e2e. will be a follow-up pr if it is troublesome to get it working soon.
