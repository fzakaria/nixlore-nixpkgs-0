From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 15:35:30 +0000
Message-ID: <425831.rc2213684979@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2213663406@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2213663406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2213684979
X-GitHub-Login: wolfgangwalther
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

> My understanding of the checklist item was "if you intend to later backport this PR, update rl-25.05 now".
> 
> If the initial PR targeting master updated rl-25.11 and then the backport PR later moves those changes to rl-25.05, we end up with rl-25.05 getting out-of-sync between branches.

Ah, interesting. I had indeed assumed that for such a backport the PR targeting master only touches the release notes for 25.11 and not 25.05. The backport would then have to move the changes from the 25.11 release notes to the 25.05 release notes. It would likely have a conflict anyway, because the latest 25.11 release notes have not been backported.

I don't think it's a good idea to have to plan ahead for backporting and writing the release notes for 25.05 against master already. A lot can happen. The decision to backport can later be changed (in both directions). I think the release notes for 25.05 should really only be thought about when doing the backport.

In fact.. I'd argue that keeping the release notes for 25.05 on the 25.11/master branch is the wrong thing to do in the first place. They'd always be outdated when changes are made during a backport only - and nobody will ever do a reverse-backport to keep them in-sync. There is also #385073, which might be related - but I didn't look into the details. I assume, however, that if the release notes for older releases were not kept on master, this issue would go away, too.
