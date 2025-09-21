From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Sun, 21 Sep 2025 15:21:28 +0000
Message-ID: <444973.rc2366274723@nixpkgs.nixlore.dev>
In-Reply-To: <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2366274723
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -495,6 +495,31 @@ In order to help the decision, CI automatically assigns [`rebuild` labels](https
> [...]
> +
> +This means that all VM tests get rebuild which poses a significant impact on the build infrastructure.
> +Hence, these PRs should either target a `staging`-branch or `batch-with-kernel-updates`, provided the following conditions apply:
> +
> +* The label `10.rebuild-all-nixos-tests` is set, or
> +* The PR is a change affecting the Linux kernel.
> +
> +The branch gets merged weekly along with Linux kernel updates which directly go to `master` and also cause a rebuild of all tests.

If you want to draw the connection between "linux kernel" and "rebuilds all tests", this should happen before, imho. It already does in the list of conditions, so maybe not additionally required.

```suggestion
The branch is merged weekly into `master`.
```
