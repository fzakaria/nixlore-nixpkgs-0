From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 15:26:10 +0000
Message-ID: <425831.rc2213663406@nixpkgs.nixlore.dev>
In-Reply-To: <425831.patch.7288dfa6c204@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.patch.7288dfa6c204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2213663406
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -10,42 +10,34 @@ For new packages please briefly describe the package or provide a link to its ho
> [...]
> -  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
> -  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
> -  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
> -- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
> -- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
> -- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
> -  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
> -- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)

> Also this template is not used for the big majority of backports via bot, idea of adjusting the release notes when backporting must be communicated differently anyway

While I'm happy with removing the backport RL stuff, I don't think this argument in the commit message addresses the right issue.

My understanding of the checklist item was "if you intend to later backport this PR, update rl-25.05 now".

If the initial PR targeting master updated rl-25.11 and then the backport PR later moves those changes to rl-25.05, we end up with rl-25.05 getting out-of-sync between branches.

So the justification for removing mention of backport release notes shouldn't be "we'll handle that later when backporting," instead the justification should be "most PRs don't need to think about backporting, and those that do should be familiar with the relevant guidance anyway."
