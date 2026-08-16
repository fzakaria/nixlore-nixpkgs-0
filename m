From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyperscan & python3Packages.hyperscan PCRE2 support
Date: Sun, 16 Aug 2026 19:46:20 +0000
Message-ID: <553417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553417
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking into updating PCRE to PCRE2 for python3Packages.hyperscan for #356387

I think the main issue is that the upstream hyperscan has (requires?) PCRE2. And its unclear how active the opensource part of the project still is, regardless i created an other issue for now (https://github.com/intel/hyperscan/issues/479) maybe there is some movement.

Right now hyperscan is incorrectly checked of in the main issue #356387 because it regressed back to using pcre in 1d981c1a8289574a8e1eb3368ec16dfad37abbdc.  

I looked at removing these packages  which doesn't seem like a great option since there are a few dependencies down the line from hyperscan.

I don't fully understand how debian and arch linux get away without pcre at all but i think it is because they don't build the chimera part is an option.
Maybe just removing the chimera part is also an option for nixpkgs?

- https://salsa.debian.org/debian/hyperscan/-/blob/master/debian/control?ref_type=heads
- https://gitlab.archlinux.org/archlinux/packaging/packages/hyperscan/-/blob/main/PKGBUILD?ref_type=heads

(I put this in a extra issue instead of #356387 to not ping just everyone, and to collect my thoughts) 

How should we proceed here? 
- @mweinelt (migrated hyperscan to PCRE2)
- @GaetanLepage (added PCRE back for hyperscan to fix build)
- @avnik (hyperscan maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/553417
