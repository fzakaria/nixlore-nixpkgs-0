From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] js8call: replace with js8call-improved
Date: Thu, 12 Feb 2026 18:52:15 +0000
Message-ID: <489709.c3892794177@nixpkgs.nixlore.dev>
In-Reply-To: <489709@nixpkgs.nixlore.dev>
References: <489709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489709#issuecomment-3892794177
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pdg137 I would just `cherry-pick` the following commits to get this backport to apply cleanly (`b253fbca8856b1a87ccc9ae377105d6ca4ad3a6a` is from HEAD release-25.11 and `HEAD` is 3cbf09a009b202ccaadc8af075f341ddc3b4fee7 from master):
```
$ git log b253fbca8856b1a87ccc9ae377105d6ca4ad3a6a..HEAD --follow -- pkgs/by-name/js/js8call/package.nix
commit 389fddabdd6291096e9c7bec660cb68fc31c6502
Author: Paul Grayson <pdg@alum.mit.edu>
Date:   Tue Feb 3 07:57:02 2026 -0800

    js8call: replace with js8call-improved at 2.5.2
    
    This package is a fork of js8call which is being more actively
    maintained. The original js8call package no longer works under nixos
    25.11: https://github.com/NixOS/nixpkgs/issues/486598

commit d364ec7f991221977466aeec7776da0db3b468e7
Author: Paul Grayson <pdg@alum.mit.edu>
Date:   Tue Feb 10 20:44:00 2026 -0800

    js8call: move to by-name

commit cc2bcafce6c623f7ca522e1d905504f0c83d4834
Author: pancaek <20342389+pancaek@users.noreply.github.com>
Date:   Sun Feb 1 13:05:11 2026 -0800

    js8call: move icon to spec-compliant location

commit 6c6e9691a71f92243e515d9b494d3967fdaa8e62
Author: Alessio Caiazza <code.git@caiazza.info>
Date:   Wed Dec 10 11:32:11 2025 +0100

    maintainers: drop melling

commit 567e8dfd8eddc5468e6380fc563ab8a27422ab1d
Author: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
Date:   Wed Dec 10 17:44:00 2025 +0100

    treewide: clean up 'meta = with' pattern
    
    This commit was created by a combination of scripts and tools:
    - an ast-grep script to prefix things in meta with `lib.`,
    - a modified nixf-diagnose / nixf combination to remove unused `with
    lib;`, and
    - regular nixfmt.
    
    Co-authored-by: Wolfgang Walther <walther@technowledgy.de>
```
> I believe we can omit the treewide commit: 567e8dfd8eddc5468e6380fc563ab8a27422ab1d since it seems to be backported to release-25.11 already cca3b04b44a5c57502fe2440cc3d2114779cc40c (although different according to git which I didnt dig into why)
