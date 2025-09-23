From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Tue, 23 Sep 2025 09:48:08 +0000
Message-ID: <444973.rc2371754893@nixpkgs.nixlore.dev>
In-Reply-To: <444973.rc2366286146@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.rc2366286146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2371754893
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -495,6 +495,31 @@ In order to help the decision, CI automatically assigns [`rebuild` labels](https
> [...]
> +
> +Changes causing a rebuild of all tests get a special [`10.rebuild-all-nixos-tests`](https://github.com/NixOS/nixpkgs/issues?q=state%3Aopen%20label%3A10.rebuild-nixos-tests) label.
> +
> +This means that all VM tests get rebuild which poses a significant impact on the build infrastructure.
> +Hence, these PRs should either target a `staging`-branch or `batch-with-kernel-updates`, provided the following conditions apply:
> +
> +* The label `10.rebuild-all-nixos-tests` is set, or
> +* The PR is a change affecting the Linux kernel.

Kernel updates rebuild all kernel modules, hence they're technically mass-rebuilds given the number of rebuilds. As a result, this also applies to other changes to the kernel-builder which we batch with kernel updates currently.

So the label is mostly for less apparent stuff such as `ruff` or the test-driver code itself.
