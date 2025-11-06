From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: include dir / idirafter ordering confusion
Date: Thu, 06 Nov 2025 13:02:26 +0000
Message-ID: <442465.c3497169422@nixpkgs.nixlore.dev>
In-Reply-To: <442465@nixpkgs.nixlore.dev>
References: <442465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442465#issuecomment-3497169422
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be related to PRs #212919, #213106 and #213108. The first PR has this explanation in the description:

> `ubootTools` build broke after #210004 where we started dropping default libc include path and switched to `-idirafter` way of specifying libc headers.
> 
> Unfortunately the way it's implemented it injects -idirafter after user's flags, not before. That allows users to inject their paths before libc include paths, not after (as it would notmally happen).
> 
> The change works it around for u-boot by pulling -idirafter libc flags before user's flags.

However, #210004 was eventually reverted by #213185. From reading those PRs, I'm not sure why this became a problem with the `sysroot` change. It seems like it was always a problem?

Cc @trofi.
