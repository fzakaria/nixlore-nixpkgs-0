From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx11: fix libxcb not being in propagatedBuildInputs
Date: Wed, 06 Aug 2025 12:18:51 +0000
Message-ID: <431322.c3159932450@nixpkgs.nixlore.dev>
In-Reply-To: <431322@nixpkgs.nixlore.dev>
References: <431322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431322#issuecomment-3159932450
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it actually correct for libx11 to propagate libxcb? i.e., do all users of libx11 also need libxcb, always? If not, the right thing to do is to add the missing libxcb dependency in the places that need it.

i think it is because `x11-xcb.pc` has xcb in requires:
```
prefix=/nix/store/pahwl2rq51dmwrn8czks27yy3sa3byg9-libX11-1.8.12
exec_prefix=${prefix}
libdir=/nix/store/pahwl2rq51dmwrn8czks27yy3sa3byg9-libX11-1.8.12/lib
includedir=/nix/store/b5i8r0l5bnaj8khjz4lsmsdph8dkha3s-libX11-1.8.12-dev/include

Name: X11 XCB
Description: X Library XCB interface
Version: 1.8.12
Requires: x11 xcb 
Cflags: -I${includedir}
Libs: -L${libdir} -lX11-xcb
```

this is also why `builder.sh` propagates libxcb
