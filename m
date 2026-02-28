From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpv: import from home-manager
Date: Sat, 28 Feb 2026 10:22:42 +0000
Message-ID: <484501.rc2867339276@nixpkgs.nixlore.dev>
In-Reply-To: <484501.rc2866627899@nixpkgs.nixlore.dev>
References: <484501@nixpkgs.nixlore.dev> <484501.rc2866627899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484501#discussion_r2867339276
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mpv.nix b/nixos/modules/programs/mpv.nix
> @@ -0,0 +1,265 @@
> [...]
> +        environment.systemPackages = [ cfg.finalPackage ];
> +        programs.mpv.finalPackage =
> +          if cfg.scripts == [ ] then
> +            cfg.package
> +          else
> +            cfg.package.override (prev: {
> +              scripts = (prev.scripts or [ ]) ++ cfg.scripts;
> +            });

Cool, if nobody complains about it in the future we should make the same change in home-manager.
