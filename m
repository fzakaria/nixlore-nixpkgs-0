From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpv: import from home-manager
Date: Sun, 22 Feb 2026 18:43:08 +0000
Message-ID: <484501.rc2838363375@nixpkgs.nixlore.dev>
In-Reply-To: <484501.patch.274c0aacb2e0@nixpkgs.nixlore.dev>
References: <484501@nixpkgs.nixlore.dev> <484501.patch.274c0aacb2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484501#discussion_r2838363375
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mpv.nix b/nixos/modules/programs/mpv.nix
> @@ -0,0 +1,257 @@
> [...]
> +          {
> +            assertion = (cfg.scripts == [ ]) || (cfg.package == pkgs.mpv);
> +            message = ''The programs.mpv "package" option is mutually exclusive with "scripts" option.'';
> +          }
> +        ];
> +      }
> +      {
> +        environment.systemPackages = [ mpvPackage ];

```suggestion
        environment.systemPackages = [ config.programs.mpv.finalPackage ];
```
