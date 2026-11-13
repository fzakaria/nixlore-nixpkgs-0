From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rasterbar-2_1_x: build dependencies with a newer C standard
Date: Fri, 13 Nov 2026 14:54:25 +0000
Message-ID: <587301.c6856537377@nixpkgs.nixlore.dev>
In-Reply-To: <587301@nixpkgs.nixlore.dev>
References: <587301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587301#issuecomment-6856537377
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phases can via overriding be enabled or disabled.
The reason we want to preserve the semantics of each phase is that one can then treat the package as a black box and use generic tooling to for example inspect it or modify it. <https://noogle.dev/f/pkgs/srcOnly/> for example will give you the source with patches applied. By comparing the files before and after patching you can generate diffs for inspection.

A quick `rg 'postUnpack =' -A3 pkgs/` reveals that packages unfortunately mostly do patching in `postUnpack`, but some use it to:

* devendoring
* set a dynamic `sourceRoot`
* unpack additional tarballs
