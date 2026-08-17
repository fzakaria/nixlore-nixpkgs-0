From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from fuse (2.x) to fuse3 (3.x)
Date: Mon, 17 Aug 2026 21:13:10 +0000
Message-ID: <526161.c5320310375@nixpkgs.nixlore.dev>
In-Reply-To: <526161@nixpkgs.nixlore.dev>
References: <526161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526161#issuecomment-5320310375
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold on, there is two things going on here.
There is the `fusermount` suid binary, which *is* a distro thing (you can't have suid in the squashfs or whatever appimage uses afaik). And there is the `fuse` library.

For the suid binary, yes that will go away, and to some degree that is a distro problem. But there is no real way to not make that break stuff. Of the packages we have in-tree, we can be relatively certain nothing uses that once we remove anything that can create a fuse2 fs, which is identical to removing any consumers of the fuse 2 package.

For out-of-tree stuff where the fuse package being linked is not a nixpkgs one, we do not have that kind of guarantee. In places where we patchelf, patchelf will start complaining, but we don't actually patchelf our AppImages afaik, instead running them in a FHS env with the necessary libs. This means an AppImage trying to dynamically load fuse library will fail if it is not bundled in the AppImage. If it *is* bundled (and looking at the [exclude list](https://github.com/AppImageCommunity/pkg2appimage/blob/master/excludelist) it isn't excluded, so it should be bundled), loading the fuse library will work (because it is bundled), but calls to the suid `fusermount` will fail because that will stop existing. *However* i am already skeptical whether AppImages can even correctly resolve suid binaries on NixOS at all in the first place.

For the record, the particular issue of dependencies on system binaries in some special location (or to exist at all) is *always* a nightmare with third-party packaging. With AppImage in particular, we may have to *also* consider funny linking problems, but realistically any third party packaging solution we don't control may struggle finding (suid) binaries on NixOS.
