From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Detect ELF ABI version for bpf build on powerpc64
Date: Sat, 26 Jul 2025 23:05:08 +0000
Message-ID: <426919.c3123505936@nixpkgs.nixlore.dev>
In-Reply-To: <426919@nixpkgs.nixlore.dev>
References: <426919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426919#issuecomment-3123505936
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume you're building natively?

I'm building natively yeah.

> I tried `pkgsCross.ppc64-elfv1.systemdMinimal`

`systemdMinimal` doesn't enable `withLibBPF`, so it won't actually test what the patch is doing.

> it fails with ncurses and kexec-tools…

You can give this branch a try if you want, but I haven't checked if there are any cross-specific issues anywhere: https://github.com/OPNA2608/nixpkgs/tree/wip/ppc64-elfv1.

Fixes for these packages are submitted to Nixpkgs in #427495 and #422007 respectively. You can find some more submitted ones by searching `is:open is:pr author:OPNA2608 powerpc64`. I think there should be enough submitted already that you're able to build up to `systemd` if you apply the PRs locally, and maybe cherry-pick some things that already landed in staging.
