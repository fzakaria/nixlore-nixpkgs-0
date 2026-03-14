From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] steam,steam-unwrapped: add Darwin bootstrap package
Date: Sat, 14 Mar 2026 20:44:33 +0000
Message-ID: <499915.rc2935804783@nixpkgs.nixlore.dev>
In-Reply-To: <499915.patch.778ea4af9227@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev> <499915.patch.778ea4af9227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915#discussion_r2935804783
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
> @@ -1,208 +1,7 @@
> [...]
> -    {
> -      inherit buildRuntimeEnv;
> -
> -      run = makeSteamRun [ steam-unwrapped ];
> -      run-free = makeSteamRun [ ];
> -    };
> -}
> +callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) { }

`steam` no longer accepts the customization parameters (`extraPkgs`, `extraLibraries`, `extraEnv`, `privateTmp`, etc.) because `package.nix` now only takes `callPackage`/`stdenv` and immediately calls into `linux.nix`/`darwin.nix` with an empty argument set. This is a breaking change: `pkgs.steam.override { ... }` is used in-tree (e.g. `nixos/modules/programs/steam.nix` and packages like `rimsort`/`xivlauncher`). Please keep the old argument interface at the top level and forward those args into the selected platform file (or make `darwin.nix` accept/ignore the same optional args) so existing overrides continue to work on Linux.
