From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Module system types.attrTag implement declaration info in options
Date: Fri, 12 Jun 2026 17:03:49 +0000
Message-ID: <531031.rc3404983874@nixpkgs.nixlore.dev>
In-Reply-To: <531031.r4487640854@nixpkgs.nixlore.dev>
References: <531031@nixpkgs.nixlore.dev> <531031.r4487640854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531031#discussion_r3404983874
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/treefmt.nix b/ci/treefmt.nix
> @@ -1,4 +1,5 @@
> -{ pkgs, ... }: {
> +{ pkgs, ... }:
> +{

Please revert this change,[^1] your PR shouldn't be touching unrelated files.

This happened because your local nixpkgs revision has a slightly outdated `ci/pinned`, as we recently bumped to a new Nixfmt version. So `nix-shell --run treefmt` was using an older nixfmt.

[^1]: with a `git commit --amend` to re-create your commit; not an actual `git revert` that'd have a separate commit
