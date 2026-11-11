From: "janvhs" <janvhs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mg-troglobit: init at 4.6
Date: Wed, 11 Nov 2026 20:37:31 +0000
Message-ID: <582150.r5864874254@nixpkgs.nixlore.dev>
In-Reply-To: <582150@nixpkgs.nixlore.dev>
References: <582150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582150#pullrequestreview-5864874254
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

[Most](https://archlinux.org/packages/extra/x86_64/mg/) [Linux](https://salsa.debian.org/debian/mg/-/blob/master/debian/upstream/metadata) [distributions](https://packages.gentoo.org/packages/app-editors/mg) except for [openSUSE](https://build.opensuse.org/projects/openSUSE:Factory/packages/mg/files/mg.spec) seem to package [hboetes' mg port](https://github.com/hboetes/mg). openSUSE also packages troglobit's extended port.
IMO it makes sense to package troglobit's version, since it seems more actively maintained, and has also been maintained for a decade.

It builds and runs mostly fine, however I found some problems that I left some comments on.

Lastly, there are optional programs which are looked up in the user's path and properly handled when missing.
When a program is missing, an obvious error message is displayed.
I don't think they should be added as a dependency, and just mention them here for completeness, since I made notes for them anyway.

- `make`, the default when using *M-x grep*
- `grep`, for using *M-x grep*
- `git`, when using *M-x gid*
- `cscope`, using *M-x cscope-index-files*
- `go` and `gofmt`, using gomode

When `git` is not installed, it shows *Not in a git repository*, but to me that is a bug and not a missing runtime dependency.
