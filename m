From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: 1.0.0-rc.1 -> 1.0.0-rc.2
Date: Sat, 15 Aug 2026 03:46:11 +0000
Message-ID: <552874.rc3788400537@nixpkgs.nixlore.dev>
In-Reply-To: <552874.patch.05470d45ba35@nixpkgs.nixlore.dev>
References: <552874@nixpkgs.nixlore.dev> <552874.patch.05470d45ba35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552874#discussion_r3788400537
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
> @@ -90,15 +94,27 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    };
> +
> +    updateScript = lib.getExe (writeShellApplication {
> +      name = "rustfs-update-script";
> +      runtimeInputs = [ nix-update ];
> +      text = ''
> +        nix-update rustfs
> +        nix-update rustfs.console

These technically need `--version=unstable` appended to them until the stable release, but since it's already on rc I left it out to avoid it getting forgotten later.
