From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sat, 26 Jul 2025 02:21:50 +0000
Message-ID: <426401.c3121011601@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3121011601
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fine by me in general, especially if the rest of nixpkgs is happy with it; but if the rest of nixpkgs wants to move on to a newer version of some library that Ceph with its "we test with versions from RHEL" approach doesn't support, reviving old versions can be a good way to allow nixpkgs to stay "fresh".

I just read up on what the actual issue is and the short version seems to be that snappy deliberately overrides cmake flags to disallow a compile time option which is sorta required for dlopen, with the sole reason of "we want to compile it like Google Chrome compiles", up to and including rejecting a PR that would unbreak this.
Since it seems more likely for Ceph to abandon snappy than to stop using dlopen (both very unlikely given the architectural status-quo), it seems reasonable to me to carry those patches on the distro side, which apparently is [exactly what's already happening for leveldb](https://github.com/NixOS/nixpkgs/blob/3ff0e34b1383648053bba8ed03f201d3466f90c9/pkgs/by-name/le/leveldb/package.nix#L24-L31) on many other distros including Debian, Ubuntu, and Arch (literally exactly the same story).

spiteful jab at Google
"patching snappy to not deliberately mess with compile flags", a sentence I did not think I had to ever write, seems like the most sensible solution which.… is just really fucked up in a lot of ways.
Real Google®©™ moment.

I do appreciate your work in actually managing to pin this to 1.2.1 within the "subtree" of packages for Ceph. I just think it's [very unlikely that the patching will ever "go away"](https://github.com/nh2/nixpkgs/blob/8c9774a3e323121a4242e603c41abc2ffeb734e9/pkgs/top-level/all-packages.nix#L2532).

It's also worrying that somehow the [very well commented patch](https://github.com/NixOS/nixpkgs/pull/406663/files#r2231891124) was just.… removed.

---

> that Ceph with its "we test with versions from RHEL" approach doesn't support

TL;DR: my point here is more or less that this isn't an "ancient version" issue, rather than an issue with the software (snappy, not ceph) that we (sadly) have to work around. The issue is not snappy 1.2.2, the issue is that the patch which is required since 1.1.9 has been removed, so maintaining a copy of snappy 1.2.1 is just technical debt on our end.

---

Sorry for being somewhat spiteful here, but this entire situation is so absurd, it's hard to stay serious for me right now.
