From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: eliminate unnecessary `__curPos` usage in nixpkgs
Date: Sat, 21 Feb 2026 22:10:12 +0000
Message-ID: <491160.rc2836721417@nixpkgs.nixlore.dev>
In-Reply-To: <491160.patch.ae276351ab53@nixpkgs.nixlore.dev>
References: <491160@nixpkgs.nixlore.dev> <491160.patch.ae276351ab53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160#discussion_r2836721417
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
> @@ -36,17 +37,22 @@ let
> [...]
>            ];
>            platforms = lib.platforms.linux;
> -        };
> -      } extraArgs
> +        }
> +        // (extraArgs.meta or { });
> +
> +        passthru = extraArgs.passthru or { };

Can we just drop this line? If we don't actually have anything in passthru sans what's defined in `extraArgs`, we can just implicitly update the set by removing passthru from `removeAttrs`.
