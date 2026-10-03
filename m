From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: multiple fixes
Date: Sat, 03 Oct 2026 01:41:58 +0000
Message-ID: <569264.c5964208922@nixpkgs.nixlore.dev>
In-Reply-To: <569264@nixpkgs.nixlore.dev>
References: <569264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569264#issuecomment-5964208922
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Both branches pass `ceph.tests`.

Both of those branches pull in the vendored patch, rather than fetching it from the AUR repo.
The problem with the AUR patch is that it causes the CMake dependency cycle, which in one of those I manually edited out of the patch (I forgot to update the commit message there).
the latest push incudes some *fetchpatch2* shenanigans to exclude the *CMakeLists.txt* changes, so that we can use the patch that applies cleanly, but without the things that break even before the build starts.

I'm currently building locally, but I'll push the whole thing back into the CI shortly.

So it's either vendoring a patch, or using the hack from 6c31598fe76dc220e3e215b369953a9ceadc4db5.
Since the AUR cgit uses Anubis I can also imagine this breaking in case something is flagged as a bot (though if it makes its way into cache.nixos.org it should be fine).

Bumping the Python version is a net positive IMHO, so I'd go with the newer Python version where possible, although fixing other packages would of course be appreciated.
