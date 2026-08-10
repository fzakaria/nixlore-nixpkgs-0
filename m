From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret2: init module
Date: Mon, 10 Aug 2026 00:17:14 +0000
Message-ID: <512297.rc3745785401@nixpkgs.nixlore.dev>
In-Reply-To: <512297.rc3744536724@nixpkgs.nixlore.dev>
References: <512297@nixpkgs.nixlore.dev> <512297.rc3744536724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512297#discussion_r3745785401
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret2.nix b/nixos/modules/services/networking/zapret2.nix
> @@ -0,0 +1,560 @@
> [...]
> +        }
> +        (lib.mkIf (builtins.any (p: p.hosts.auto.enable) (builtins.attrValues cfg.profiles)) {
> +          StateDirectory = "zapret2";
> +        })
> +      ];
> +    };
> +
> +    networking.nftables = lib.mkIf cfg.firewall.configureAutomatically {

Done, also I changed to `lib.mkDefault` for enable so that if someone sets false, it will show the assert error rather than the merge error
