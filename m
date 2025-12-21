From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sun, 21 Dec 2025 00:09:59 +0000
Message-ID: <472353.rc2637448585@nixpkgs.nixlore.dev>
In-Reply-To: <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.patch.b015d914e552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2637448585
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/bore.nix b/nixos/modules/services/networking/bore/bore.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +        (lib.mkIf (!cfg.skipServerPortCheck) {
> +          assertion = lib.allUnique (extractRemoteAddrs (getEnabled cfg.servers));
> +          message = ''
> +            nix-bore: Detected duplicate values for bore remote `bind-addr`s in `services.bore.servers`. Ensure `bind-addr` is unique across servers!
> +            (To turn off this assertion, set `services.bore.skipServerPortCheck = true;`)
> +          '';
> +        })

It'd be helpful to users if these assertions printed some of the offending values and/or where they're defined.
