From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/tests: support a few more running on darwin + hygiene
Date: Sun, 16 Aug 2026 16:58:23 +0000
Message-ID: <551799.rc3792282205@nixpkgs.nixlore.dev>
In-Reply-To: <551799.patch.c331b4f354c4@nixpkgs.nixlore.dev>
References: <551799@nixpkgs.nixlore.dev> <551799.patch.c331b4f354c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551799#discussion_r3792282205
X-GitHub-Login: Ma27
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

Does it make sense to somehow join this logic?
I think that might be useful since right now you can't use this logic if you're having downstream tests for modular services, no?
