From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Mon, 29 Sep 2025 07:41:59 +0000
Message-ID: <444973.rc2386999084@nixpkgs.nixlore.dev>
In-Reply-To: <444973.rc2366286146@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.rc2366286146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2386999084
X-GitHub-Login: wolfgangwalther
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

It's not set in stone. It was suggested, I think, by @emilazy so I implemented it - but we can also change that and always apply the label if that's what works better.
