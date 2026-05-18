From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: clean up Darwin patches
Date: Mon, 18 May 2026 10:46:06 +0000
Message-ID: <519065.rc3258254022@nixpkgs.nixlore.dev>
In-Reply-To: <519065.patch.aa88a8b5dd14@nixpkgs.nixlore.dev>
References: <519065@nixpkgs.nixlore.dev> <519065.patch.aa88a8b5dd14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519065#discussion_r3258254022
X-GitHub-Login: balsoft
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

Is there a reason to make these links less precise? I think it's better to have the exact commit ranges that are diffed, rather than just the repo itself.
