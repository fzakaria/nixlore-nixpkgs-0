From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Sun, 03 May 2026 20:50:22 +0000
Message-ID: <511900.c4367145110@nixpkgs.nixlore.dev>
In-Reply-To: <511900@nixpkgs.nixlore.dev>
References: <511900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511900#issuecomment-4367145110
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to add here that Alpine partially disables `-fstack-clash-protection` ([source](https://gitlab.alpinelinux.org/alpine/aports/-/blob/master/community/deno/APKBUILD#L114)) and Arch Linux sets `_FORTIFY_SOURCE` to level 2 instead of 3 ([source](https://gitlab.archlinux.org/archlinux/packaging/packages/deno/-/blob/main/PKGBUILD#L49)).
Alpine also [sets](https://gitlab.alpinelinux.org/alpine/aports/-/blob/master/community/deno/APKBUILD#L114) the stack size and `-g1` instead of `-g`, and some more.

Edit: I disabled two hardening options in https://github.com/NixOS/nixpkgs/pull/516229.

I once got one of these build failures on a local machine some days ago, but it's hard to repeat it and test if some of the above fixes that build failures.
