From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: move kernel configuration out of the platform structure
Date: Tue, 16 Jun 2026 00:42:14 +0000
Message-ID: <530133.rc3417428329@nixpkgs.nixlore.dev>
In-Reply-To: <530133.patch.31d1d80b3fb5@nixpkgs.nixlore.dev>
References: <530133@nixpkgs.nixlore.dev> <530133.patch.31d1d80b3fb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530133#discussion_r3417428329
X-GitHub-Login: MattSturgeon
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

This is causing issues when multiple revisions of Nixpkgs (before and after this change) are being used together.

E.g. 
- A host module system is using `nixos-26.05` and produces an elaborated system for its `_module.args.pkgs` instance.
- A sub-module system is using `nixpkgs-unstable`, but inherits the host's `pkgs.stdenv.hostPlatform`
- The sub-module then applies `nixpkgs-unstable`'s `lib.systems.elaborate` to `hostPlatform`
- Trips up on this assertion

Downstream example issues: https://github.com/nix-community/nixvim/issues/4408 https://github.com/nix-community/nixvim/issues/4426

My instinct is that we should be using the `oldestSupportedRelease` pattern here, and only displaying warnings/errors after all supported releases are compatible with the new layout.
