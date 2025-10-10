From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sdrangel: fix build
Date: Fri, 10 Oct 2025 15:34:38 +0000
Message-ID: <449871.c3390806208@nixpkgs.nixlore.dev>
In-Reply-To: <449871@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871#issuecomment-3390806208
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leona-ya Done, thanks :)

## airspy

The latest release was very old (~5 years ago) so I bumped the package to the latest commit/unstable, this made it build against cmake 4.

## aptdec

The repository seems to be archived now so I directly set the cmake flag in the derivation.

## cm256cc

Bumping it to 1.1.2 made it build against cmake 4.

## dab_lib

~The package was already following `master` (the latest release is like 8 years old), simply bumping it made it build against cmake 4.~
While doing this made the package build, its latest version's ABI is incompatible with `sdrangel` (which is the only package depending on it) and broke it. I've tried using `fetchpatch` to apply only the commit which changed the minimum cmake version but it led to conflict, so at the end I've set the cmak flag in the derivation for this package too. 

## mbelib

The latest commit is 6 years old, there are 2 open PRs but they have been ignored so I've set `cmakeFlags` in the derivation.

---

I added myself as maintainer to all the packages (`mbelib` was orphan).
Tagging all the involved packages' maintainers: @sikmir @lxwntr @alkeryn
