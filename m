From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/README: add github-script policy
Date: Mon, 20 Oct 2025 21:47:26 +0000
Message-ID: <453985.rc2446210468@nixpkgs.nixlore.dev>
In-Reply-To: <453985.patch.ce8c42d99534@nixpkgs.nixlore.dev>
References: <453985@nixpkgs.nixlore.dev> <453985.patch.ce8c42d99534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453985#discussion_r2446210468
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -10,6 +10,14 @@ In order to ensure that the needed packages are generally available without buil
>  
>  Run [`update-pinned.sh`](./update-pinned.sh) to update it.
>  
> +## GitHub Actions specific code
> +
> +Some of the code is specific to GitHub Actions.

I think this should be
```suggestion
Some of the code is specific to GitHub.
```

because almost all such code is not specific to GHA, but can also be run in other environments (and indeed should be for testability).

Btw note that this also means that code which doesn't interact with GitHub doesn't fall under this policy (e.g. `ci/eval`, `nixpkgs-vet`), and indeed I think it should be the goal to make the code as GitHub-independent as possible.
