From: "wasdhjklxyz" <wasdhjklxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-enter: fix PATH for commands inside chroot
Date: Thu, 29 Jan 2026 21:51:18 +0000
Message-ID: <484931.c3820601216@nixpkgs.nixlore.dev>
In-Reply-To: <484931@nixpkgs.nixlore.dev>
References: <484931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484931#issuecomment-3820601216
X-GitHub-Login: wasdhjklxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First off, sorry for PR bot spam from all these changes first time contributor here and didn't read the correct docs for what branches I should merge into first time around...

> Shouldn't this target `staging-nixos` instead? Since this rebuilds all NixOS tests.

I see in the docs ([source](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-rebuilding-all-nixos-tests)):
> Hence, these PRs should either target a staging-branch or staging-nixos, provided one of following > conditions applies:
>    - The label 10.rebuild-nixos-tests is set, or
>    - The PR is a change affecting the Linux kernel.

I see that the bot tagged this PR with `10.rebuild-nixos-tests` so either branch should be correct. But a little bit above that bit I see that the `staging-nixos` is used for "critical security fixes" ([source](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging)).

You could make the argument that this is fixing a mismatch between a vulnerable (from the installer's system) and a non-vulnerable (the target's system) package/binary/whatever being used but thats assuming the target system you're chrooting into has up-to-date/patched packages/binaries/whatever. Even then, I don't think, under this assumption, this would qualify this as a "critical security fix."
