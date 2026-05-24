From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: clean up Darwin patches
Date: Sun, 24 May 2026 18:51:08 +0000
Message-ID: <519065.rc3295143707@nixpkgs.nixlore.dev>
In-Reply-To: <519065.rc3258254022@nixpkgs.nixlore.dev>
References: <519065@nixpkgs.nixlore.dev> <519065.rc3258254022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519065#discussion_r3295143707
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -201,39 +177,41 @@ optionals noSysDirs (
> [...]
>  # GitHub's "compare" API produces unstable diffs, so we resort to reusing
>  # diffs from the Homebrew repo.
> -++ optionals canApplyIainsDarwinPatches (
> +++ optionals stdenv.targetPlatform.isDarwin (
>    {
>      "15" = [
> -      # Patches from https://github.com/iains/gcc-15-branch/compare/releases/gcc-15..gcc-15.1-darwin-rc1
> +      # Patches from https://github.com/iains/gcc-15-branch

It had already drifted away from being accurate, see e.g. 02eb6d057194cd9670bfe669617161d9e7736f5a, without anybody noticing. Since we rely on Homebrew for stable patch URLs and to keep them updated with the upstream, it seems probably better and less prone to bitrot to point people to the relevant trusted source and let them check for an appropriate branch if they want to verify. I don’t feel super strongly, though.
