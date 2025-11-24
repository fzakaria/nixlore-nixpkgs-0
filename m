From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Mon, 24 Nov 2025 17:07:47 +0000
Message-ID: <462164.rc2557090094@nixpkgs.nixlore.dev>
In-Reply-To: <462164.patch.7e5bb170f70d@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev> <462164.patch.7e5bb170f70d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#discussion_r2557090094
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
> @@ -22,37 +24,38 @@
> [...]
> +      destination = "/bin/nix-prefetch-${tool}";
> +      text =
> +        # nix-hash + nix-store on system PATH to avoid cyclic dependencies
> +        # sh
> +        ''
> +          #!${lib.getExe shell}
> +          set -eu
> +          export PATH="${lib.makeBinPath (deps ++ [ coreutils ])}:$PATH"

I'd be totally fine with putting `coreutils` into the deps line of each of these, as you did with `gnused`.
