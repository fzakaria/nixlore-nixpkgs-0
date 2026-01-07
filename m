From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] fix pkgsMusl.stdenv
Date: Wed, 07 Jan 2026 12:43:34 +0000
Message-ID: <473403.c3718691616@nixpkgs.nixlore.dev>
In-Reply-To: <473403@nixpkgs.nixlore.dev>
References: <473403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473403#issuecomment-3718691616
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we not gating the gnumake patches to musl? As the comment explained just above the changed code, various `libc`s have conflicting prototypes for `getopt` and `getenv`. Doing this unconditionally could break other non-`glibc` `libc`s.

We avoid conditional patch application where possible in Nixpkgs because it causes patches to get missed when doing package updates, and multiple conditional patches can end up conflicting with each other.  The prototypes of `getopt` and `getenv` are specified by POSIX, so libcs with conflicting prototypes would be non-conforming.  The upstream behaviour of GNU Make, which will hopefully be fixed when they accept the patches, is not compatible with modern C because an empty argument list now means "no arguments" instead of "arguments unspecified".
