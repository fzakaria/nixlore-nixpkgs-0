From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbsd.makefs: fix build on Linux
Date: Wed, 11 Nov 2026 23:04:53 +0000
Message-ID: <586808.c6809251089@nixpkgs.nixlore.dev>
In-Reply-To: <586808@nixpkgs.nixlore.dev>
References: <586808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586808#issuecomment-6809251089
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like over in nixbsd we use the freebsd makefs tool in order to generate openbsd filesystem images from a linux host. https://github.com/nix-community/nixbsd/blob/fa821ab6c2a09dfb0411cbe52df25fe878b0f8b4/modules/virtualisation/qemu-vm.nix#L262
>
> This could definitely be a good change but given that this seems to have been motivated by just zhf I am hesitant to merge it. This should probably not get touched until someone is ready to actually do interesting things with openbsd.

I agree that nobody should be doing anything new with OpenBSD here without someone actually working on it. This PR is not that though, it is a regression fix for something that already landed in master last month.

#552510 (merged in october) turned the headers like `include/util.h` from empty files into `#include_next <util.h>`. That works on OpenBSD, but glibc has neither header, so the linux build has failed since then (https://hydra.nixos.org/build/352438233). `platforms = lib.platforms.all` was left untouched, so Hydra keeps building it on Linux.

My PR does not change behaivior. It is just a regression fix for #552510 that only restores what has worked before. Also, the two forwards are guarded with `#ifdef __OpenBSD__`, so **nothing changes on OpenBSD**. I built it and `makefs -t ffs` produces an image again. I also cross-built it for OpenBSD (`nix-build -A pkgsCross.x86_64-openbsd.openbsd.makefs`) with and without this PR: both build and the resulting `bin/makefs` is byte-identical (same sha256), so the OpenBSD side is completely unchanged, while fixing the Linux side. So there is absolutely no need to be hesitant.

If you would rather not support Linux for this package until someone needs it, `meta.platforms = lib.platforms.openbsd` is also an alternative and I'm happy to switch the PR to that. Either way master should not keep a known broken build.
