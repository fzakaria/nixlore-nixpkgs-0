From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Sep 2025 14:35:45 +0000
Message-ID: <439258.rc2359640939@nixpkgs.nixlore.dev>
In-Reply-To: <439258.r3240122509@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.r3240122509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2359640939
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-binary.nix b/pkgs/development/compilers/ghc/9.6.6-binary.nix
> @@ -0,0 +1,386 @@
> [...]
> +        -e 's/"powerpc64-linux-gnu-ar")/"ar")/g' \
> +        -e 's/"powerpc64-linux-gnu-ranlib")/"ranlib")/g' \
> +        -e 's/"llc-18")/"llc")/g' \
> +        -e 's/"opt-18")/"opt")/g' \
> +        -e 's/"Use LibFFI", "YES"/"Use LibFFI", "NO"/g' \
> +        -e 's|"C compiler link flags", ""|"C compiler link flags", "-L${libffi.out}/lib -L${numactl.out}/lib"|g' \
> +        -e 's|"C++ compiler link flags", ""|"C++ compiler link flags", "-L${libffi.out}/lib -L${numactl.out}/lib"|g' \
> +        "$out/lib/ghc/lib/settings"

Too bad `ghc-settings-edit` depends on GHC being built… I wonder if the partially installed GHC would be enough to build `ghc-settings-edit.lhs` here – but it's probably a bad idea.

I think we should use `substituteInPlace` with `--replace-fail` here, if possible.
