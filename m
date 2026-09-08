From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/tests: support a few more running on darwin + hygiene
Date: Tue, 08 Sep 2026 10:12:00 +0000
Message-ID: <551799.rc3956754809@nixpkgs.nixlore.dev>
In-Reply-To: <551799.rc3792282205@nixpkgs.nixlore.dev>
References: <551799@nixpkgs.nixlore.dev> <551799.rc3792282205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551799#discussion_r3956754809
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -95,13 +95,38 @@ let
> [...]
>    evalMinimalConfig = module: nixosLib.evalModules { modules = [ module ]; };
> +
> +  /**
> +    On platforms where NixOS does not run natively, nixosTests is still available
> +    as a convenience for running VM tests. This makes them easier to use, and it
> +    sidesteps the question of nested virtualisation.
> +
> +    `runTest` already includes similar logic as part of its [public] interface.

Thank you! I completely forgot about `pkgs.pkgsLinux` when I wrote this somehow.
Now it's an `inherit (pkgs) pkgsLinux;` where the same comment applies.
