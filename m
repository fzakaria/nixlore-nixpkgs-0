From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: add archiveReproducibilityWorkaround option
Date: Fri, 25 Jul 2025 17:44:41 +0000
Message-ID: <428377.rc2231696674@nixpkgs.nixlore.dev>
In-Reply-To: <428377.patch.72299b373321@nixpkgs.nixlore.dev>
References: <428377@nixpkgs.nixlore.dev> <428377.patch.72299b373321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428377#discussion_r2231696674
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -21,6 +24,7 @@ lib.makeOverridable (
>      sparseCheckout ? [ ],
>      githubBase ? "github.com",
>      varPrefix ? null,
> +    archiveReproducibilityWorkaround ? false,

I don't think we should call this a workaround. It is a reimplementation of export-subst, and ideally that would have been something that's exposed by git. Other than that, this is a good solution to the problem, even if the constraints aren't very fun.

```suggestion
    pureExportSubst ? false,
```
