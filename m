From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/README: document nixpkgs-merge-bot
Date: Sat, 01 Nov 2025 22:56:02 +0000
Message-ID: <457657.rc2483986080@nixpkgs.nixlore.dev>
In-Reply-To: <457657.patch.830653ddac09@nixpkgs.nixlore.dev>
References: <457657@nixpkgs.nixlore.dev> <457657.patch.830653ddac09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457657#discussion_r2483986080
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -18,6 +18,40 @@ The goal is to eventually have all GitHub specific code in `ci/github-script` an
> [...]
> +### Merge bot constraints
> +
> +To ensure security and a focused utility, the bot adheres to specific limitations:
> +
> +- The PR only touches files located under `pkgs/by-name/*`.
> +- The PR is authored by [@r-ryantm](https://github.com/r-ryantm) or a [committer][committers].
> +- The PR targets `master`, `staging`, or `staging-next`.
> +- The triggering user is a maintainer of all packages affected by the PR.

```suggestion
- The triggering user is a maintainer of all packages touched by the PR.
```

"affected" could be interpreted to include rebuilds, which is not the case.

Alternatively:


```suggestion
- The triggering user is a maintainer of all packages directly affected by the PR.
```

(not sure)

or:


```suggestion
- The triggering user is a maintainer of all packages directly changed by the PR.
```
