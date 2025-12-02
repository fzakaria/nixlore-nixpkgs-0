From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Tue, 02 Dec 2025 13:14:41 +0000
Message-ID: <462164.rc2581132249@nixpkgs.nixlore.dev>
In-Reply-To: <462164.rc2557088518@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev> <462164.rc2557088518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#discussion_r2581132249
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

I’m not sure I understand which direction you are aiming at rethinking about this. Remove gitMinimal in favor of git or removing git-lfs in favor of git too?
