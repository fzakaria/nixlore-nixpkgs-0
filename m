From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-unwrapped: wrong GTK theme/font used after updating from 74cc63f to 8f0500b
Date: Thu, 23 Jul 2026 12:39:37 +0000
Message-ID: <540847.c5058480020@nixpkgs.nixlore.dev>
In-Reply-To: <540847@nixpkgs.nixlore.dev>
References: <540847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540847#issuecomment-5058480020
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I am unable to reproduce this issue currently.
```
❯ git log --no-merges 9a4f6ae..77befb5 -- pkgs/build-support/build-mozilla-mach/ 
commit 1eadb818dd32685855fe25d6cf188e42d3170328 (mweinelt/build-mozilla-mach-structured-and-strict, build-mozilla-mach-structured-and-strict)
Author: Martin Weinelt <hexa@darmstadt.ccc.de>
Date:   Thu Jul 9 00:48:08 2026 +0200

    buildMozillaMach: enable structuredAttrs and strictDeps

commit 1cb1099ea97eefaaaa1833b97f964e4c81fde20c (mweinelt/rust-cbindgen-0.29.4, rust-cbindgen-0.29.4)
Author: Martin Weinelt <hexa@darmstadt.ccc.de>
Date:   Tue Jun 30 03:08:30 2026 +0200

    buildMozillaMach: backport cbindgen 0.29.4 compat
    
    Cherry-picked from 153 to remain compatible with cbindgen 0.29.4.

commit b7a93ec9e6b5dd233d70b1c9dc1ca2740773d881
Author: Martin Weinelt <hexa@darmstadt.ccc.de>
Date:   Sat May 16 02:00:36 2026 +0200

    buildMozillaMach: use python3.13 for versions below 143.0
```
My money is on either `structuredAttrs` or `strictDeps` (https://github.com/NixOS/nixpkgs/commit/5f5ba51711a4c520da4e791439e73ac3ae7dc095), but I'm not sure that I understand how they would cause this. And with no reproducer on my end … though.
