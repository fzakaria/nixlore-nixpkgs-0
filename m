From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple packages are pinned to a vulnerable version of pnpm
Date: Tue, 30 Jun 2026 14:29:23 +0000
Message-ID: <536623.c4844578670@nixpkgs.nixlore.dev>
In-Reply-To: <536623@nixpkgs.nixlore.dev>
References: <536623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536623#issuecomment-4844578670
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After an update, I'm currently getting the following on a `nixos-rebuild switch`:
> 
> ```
>        error: Refusing to evaluate package 'pnpm-10.29.2' in /nix/store/agyg2m8bkbcr2d5p57my3bla8794arlp-source/pkgs/development/tools/pnpm/generic.nix:164 because it is marked as insecure
> 
>        Known issues:
>         - CVE-2026-48995
>         - CVE-2026-50014
>         - CVE-2026-50015
>         - CVE-2026-50016
>         - CVE-2026-50017
>         - CVE-2026-50573
>         - CVE-2026-55699
> ```
> 
> Apparently that comes from my having `signal-desktop` installed, which was pinned to this version of pnpm alongside a whole host of other packages in [#497702](https://github.com/NixOS/nixpkgs/pull/497702).

There's a list of affected packages and whether they have been fixed(on master and the backport branches) here: https://github.com/NixOS/nixpkgs/issues/535580#issuecomment-4809489104 though you will have to wait for those fixes to get into channels. In the meantime, allowing `pnpm_10_29_2` is fine from a technical perspective(at least from mine), and you won't need it eventually.
