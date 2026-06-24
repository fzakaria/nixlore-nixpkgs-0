From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: move kernel configuration out of the platform structure
Date: Wed, 24 Jun 2026 01:33:46 +0000
Message-ID: <530133.rc3464012072@nixpkgs.nixlore.dev>
In-Reply-To: <530133.rc3417428329@nixpkgs.nixlore.dev>
References: <530133@nixpkgs.nixlore.dev> <530133.rc3417428329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530133#discussion_r3464012072
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -692,6 +690,11 @@ let
>          };
>        };
>      in
> +    # TODO: Remove in 27.05.
> +    assert
> +      args ? linux-kernel
> +      -> throw "lib.systems.elaborate: linux-kernel has been removed; see the 26.11 release notes";

Mixing `lib` and `pkgs` versions is not really supported – at least `lib.systems` and `pkgs` versions.
