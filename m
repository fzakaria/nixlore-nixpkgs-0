From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpv: import from home-manager
Date: Fri, 27 Feb 2026 23:29:37 +0000
Message-ID: <484501.rc2866627899@nixpkgs.nixlore.dev>
In-Reply-To: <484501.patch.274c0aacb2e0@nixpkgs.nixlore.dev>
References: <484501@nixpkgs.nixlore.dev> <484501.patch.274c0aacb2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484501#discussion_r2866627899
X-GitHub-Login: Stebalien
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

@ambroisie given your comments in [your home-manager PR](https://github.com/nix-community/home-manager/pull/8776/changes#r2833199093), `programs.mpv.package` and `programs.mpv.scripts` are no longer exclusive in this module. That also means I didn't bother to add an `extraMakeWrapperArgs` option.

From my testing, this works just fine. If it turns out to be an issue... we won't have broken any existing users given that this is a new module.
