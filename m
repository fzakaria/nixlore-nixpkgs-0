From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: move settings to a separate file
Date: Wed, 10 Jun 2026 19:59:36 +0000
Message-ID: <530490.rc3391152540@nixpkgs.nixlore.dev>
In-Reply-To: <530490.patch.e99b887ce87a@nixpkgs.nixlore.dev>
References: <530490@nixpkgs.nixlore.dev> <530490.patch.e99b887ce87a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530490#discussion_r3391152540
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/treefmt.nix b/ci/treefmt.nix
> @@ -0,0 +1,122 @@
> +{ pkgs, ... }: {
> +  # Important: The auto-rebase script uses `git filter-branch --tree-filter`,
> +  # which creates trees within the Git repository under `.git-rewrite/t`,
> +  # notably without having a `.git` themselves.
> +  # So if this projectRootFile were the default `.git/config`,
> +  # having the auto-rebase script use treefmt on such a tree would make it
> +  # format all files in the _parent_ Git tree as well.
> +  projectRootFile = ".git-blame-ignore-revs";

**Off-topic:** if we move away from treefmt-nix to `treefmt.withConfig`, then we won't need to provide a `projectRootFile` at all; `treefmt`'s default is to ask `git rev-parse --show-toplevel` where the worktree's root is.
