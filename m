From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: disable `nixosTests.nixos-test-driver.containers` for now
Date: Tue, 24 Mar 2026 11:43:28 +0000
Message-ID: <503014.rc2980932661@nixpkgs.nixlore.dev>
In-Reply-To: <503014.patch.39cb250ae878@nixpkgs.nixlore.dev>
References: <503014@nixpkgs.nixlore.dev> <503014.patch.39cb250ae878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503014#discussion_r2980932661
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -150,7 +150,9 @@ in
>      node-name = runTest ./nixos-test-driver/node-name.nix;
>      busybox = runTest ./nixos-test-driver/busybox.nix;
>      console-log = runTest ./nixos-test-driver/console-log.nix;
> -    containers = runTest ./nixos-test-driver/containers.nix;
> +    # Disabled until we figure out if we want to expose `/dev/net` in the build
> +    # sandbox on Hydra. See <https://github.com/NixOS/infra/issues/987>.
> +    # containers = runTest ./nixos-test-driver/containers.nix;

Can't we disable it with `meta.hydraPlatforms = [];`? While Hydra shouldn't build it, I'd very much like to keep it "accessible" in-tree.
