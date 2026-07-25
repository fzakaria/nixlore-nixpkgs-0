From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/programs/kopia: init
Date: Sat, 25 Jul 2026 16:05:44 +0000
Message-ID: <516018.rc3650482122@nixpkgs.nixlore.dev>
In-Reply-To: <516018.rc3650470053@nixpkgs.nixlore.dev>
References: <516018@nixpkgs.nixlore.dev> <516018.rc3650470053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516018#discussion_r3650482122
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kopia.nix b/nixos/modules/programs/kopia.nix
> @@ -0,0 +1,96 @@
> [...]
> +            ];
> +          };
> +    in
> +    lib.mkMerge [
> +      (lib.mkIf cfg.enable {
> +        environment.systemPackages = [ kopiaFinal ];
> +      })
> +      (lib.mkIf cfg.ui.enable {

I would say so, yes. That way you get the UI without adding `kopia` to your path. Kopia is very usable with just the UI and no CLI, so I could imagine some people might want that
