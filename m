From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Sun, 21 Sep 2025 13:56:33 +0000
Message-ID: <444973.rc2366242513@nixpkgs.nixlore.dev>
In-Reply-To: <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2366242513
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -495,6 +495,34 @@ In order to help the decision, CI automatically assigns [`rebuild` labels](https
> [...]
> +Changes causing a rebuild of all tests get a special [`10.rebuild-all-nixos-tests`](https://github.com/NixOS/nixpkgs/issues?q=state%3Aopen%20label%3A10.rebuild-nixos-tests) label.
> +
> +This means that all VM tests get rebuild which poses a significant impact on the build infrastructure.
> +Hence, these PRs should either target a `staging`-branch or `batch-with-kernel-updates`, provided the following
> +conditions apply:
> +
> +* The label `10.rebuild-all-nixos-tests` is set.
> +* The PR either rebuilds <500 derivations OR is a change affecting the Linux kernel.

Note that I set up CI in a way that will *only set the nixos-tests label, when there are fewer than 500 package rebuilds*, so the first part of the second condition always applies when the first condition applies.

Also it means that changes that affect the Linux kernel will likely *not* have the label, so the conditions should be:

```suggestion
* The label `10.rebuild-all-nixos-tests` is set, or
* The PR is a change affecting the Linux kernel.
```

(The sentence above needs adjustment along the line of "provided *one* of the following conditions applies".
