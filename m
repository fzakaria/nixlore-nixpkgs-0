From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: eliminate unnecessary `__curPos` usage in nixpkgs
Date: Thu, 19 Mar 2026 18:47:31 +0000
Message-ID: <491160.rc2962048081@nixpkgs.nixlore.dev>
In-Reply-To: <491160.rc2836721417@nixpkgs.nixlore.dev>
References: <491160@nixpkgs.nixlore.dev> <491160.rc2836721417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160#discussion_r2962048081
X-GitHub-Login: philiptaron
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

Yep, done. Removed the explicit passthru line and took it out of removeAttrs so it flows through naturally. Verified that metricbeat7.passthru.tests still works and that packages without an explicit passthru get the default buildGoModule passthru attrs.
