From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Fri, 08 Aug 2025 11:59:23 +0000
Message-ID: <427723.rc2262766352@nixpkgs.nixlore.dev>
In-Reply-To: <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev> <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#discussion_r2262766352
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
> @@ -0,0 +1,248 @@
> [...]
> +      wants = [
> +        "network.target"
> +        "monero.service"
> +        "system-modules-load.target"
> +      ];
> +      wantedBy = [ "multi-user.target" ];
> +      script = ''
> +        ${lib.getExe pkgs.p2pool} \

If you could add a package option so `pkgs.p2pool` could be swapped out that'd be ideal
