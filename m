From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetchgit.withGitConfig: fix build
Date: Mon, 02 Mar 2026 17:53:32 +0000
Message-ID: <495684.rc2873857932@nixpkgs.nixlore.dev>
In-Reply-To: <495684.rc2873809382@nixpkgs.nixlore.dev>
References: <495684@nixpkgs.nixlore.dev> <495684.rc2873809382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495684#discussion_r2873857932
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
> @@ -238,21 +239,15 @@
> [...]
> -      sha256 = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
> -    };
> +  withGitConfig = testers.invalidateFetcherByDrvHash fetchgit {
> +    name = "fetchgit-with-config";
> +    url = "https://doesntexist.forsure/NixOS/nix";
> +    rev = "9d9dbe6ed05854e03811c361a3380e09183f4f4a";
> +    sha256 = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
> +    gitConfigFile = writeText "gitconfig" (

Yes, `lib` re‐exports `builtins.toFile` (and should be preferred over `builtins` whenever possible; I think we may have this documented somewhere).

`builtins.fetchGit` blocks eval on network I/O; writing a `.drv` to the store, as `lib.writeText` does, is the same expense as writing contents directly to a store path (and then of course the actual build later on is potentially substantially more expensive and may even involve going through the network).
