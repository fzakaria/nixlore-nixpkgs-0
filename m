From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableaunoir: init at 0.1-unstable-2026-03-11
Date: Fri, 10 Apr 2026 12:55:31 +0000
Message-ID: <494879.rc3064373722@nixpkgs.nixlore.dev>
In-Reply-To: <494879.patch.fdf0a238c03c@nixpkgs.nixlore.dev>
References: <494879@nixpkgs.nixlore.dev> <494879.patch.fdf0a238c03c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494879#discussion_r3064373722
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tableaunoir.nix b/nixos/modules/services/web-apps/tableaunoir.nix
> @@ -0,0 +1,104 @@
> [...]
> +              };
> +              locations."/ws-server" = {
> +                return = "404";
> +              };
> +            };
> +          }
> +      )
> +      // (

watch out with attrSet updating like this, `//` only merges the top set of attrs, not recursively. This can lead to some confusing bugs. Use [recursiveUpdate](https://noogle.dev/f/lib/recursiveUpdate) where possible.
