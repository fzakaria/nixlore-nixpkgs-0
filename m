From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Tue, 25 Nov 2025 07:35:25 +0000
Message-ID: <462164.rc2558840454@nixpkgs.nixlore.dev>
In-Reply-To: <462164.rc2557088518@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev> <462164.rc2557088518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#discussion_r2558840454
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
> @@ -61,32 +64,69 @@ rec {
> [...]
> +    tool = "git";
> +    src = ../../../build-support/fetchgit/nix-prefetch-git;
> +    shell = bash;
> +    deps = [
> +      findutils
> +      gawk
> +      gitMinimal
> +      git-lfs

That said, I think this should still be `gitMinimal` + `git-lfs` tho. If trying to stay small, we don’t need `pythonSupport` or `perlSupport` or the manual, which are the default for `git`, just to run these scripts.
