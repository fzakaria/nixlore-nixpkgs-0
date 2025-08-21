From: "223740" <223740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] added GCC as an objective c compiler, added gnustep-packages that use gcc
Date: Thu, 21 Aug 2025 14:13:28 +0000
Message-ID: <435551.c3210790557@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551#issuecomment-3210790557
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GNUstep upstream [specifically recommend against using GCC](https://developer.gnustep.org/Guides/Setup/Linux/index.html):
> 
> > Avoid your distribution packages – it is often outdated and sometimes is compiled using GCC, which disables ARC and modern Objective-C features.
> 
> Is there a reason we should diverge from that recommendation, given that mixing code compiled with GCC and Clang is a fully‐supported use case and should not cause any issues? We certainly don’t want to introduce new separate copy‐pasted `*-gcc` variant packages for something that can be done with a simple override, in any case.

I do not think it should be default (clang should stay the default) but it may be useful to keep this for legacy software that requires gcc. I am also happy not to merge it and maintain my fork for my purposes. It also adds better compatibility with mainstream distros because they offer a gcc-built GNUStep runtime. But I do not have any hard feelings about not adding this and keep it seperate.

There are some discrepancies between gcc and clang which might be a concern to some. Plus GCC is a better compiler on Linux IMHO.

As for the coding style I am happy to improve it if it becomes clear whether to merge this or to keep it separate.
