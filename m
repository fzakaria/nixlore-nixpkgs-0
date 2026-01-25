From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Sun, 25 Jan 2026 11:34:50 +0000
Message-ID: <456481.rc2725409181@nixpkgs.nixlore.dev>
In-Reply-To: <456481.rc2694781116@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.rc2694781116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2725409181
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -94,20 +93,44 @@ let
> [...]
> -  listToPing = lib.concatMap (
> +  userPings =
>      pkg:
>      map (maintainer: {
> -      id = maintainer.githubId;
> -      inherit (maintainer) github;
> +      type = "user";
> +      user = toString maintainer.githubId;

I'll refactor it to make it more obvious, but the reason is for the `groupBy` later, which needs to distinguish on strings
