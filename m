From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin{,-web}: 10.11.11 -> 12.0
Date: Fri, 11 Sep 2026 14:57:08 +0000
Message-ID: <561130.c5636360158@nixpkgs.nixlore.dev>
In-Reply-To: <561130@nixpkgs.nixlore.dev>
References: <561130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561130#issuecomment-5636360158
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to provide 12.0 as option in NixOS 26.05?

> I like how some packages handle it by giving you the option of different versions, e.g. for the Linux kernel or Unifi

I have done that for NetBox for quite a number of NixOS releases, and just removed it. It was a mistake, in my opinion, one that added quite a maintenance burden.

It's pretty awkward to provide multiple versions for a package that doesn't support the older version, so you have to mark every old versions as insecure since it's end-of-life, and each major upgrade is a pain, since you have to remember to go through lots of hoops:

- add a new package, instead of changing the existing one, so the nixpkgs-bot and the update script can't pick it up,
- change the package alias
- add a new the `stateVersion` comparison in the NixOS module
- add a new NixOS test
- remove "old old" versions (the file itself, the test, and the `stateVersion` comparison)

Everyone that has published PRs for upgrading a major upgrade of NetBox (myself definitely included) has forgotten multiple of those, which meant multiple back and forth in reviews, and slower upgrades.

And there's lots of little things, like `git diffs` don't work naturally, you still have to check that every version variant still works in a moving ecosystem, etc.

---

As for Jellyfin backports, I don't see many things to backport. Every [GHSA published by the Jellyfin team](https://github.com/jellyfin/jellyfin/security) has been fixed in Jellyfin 10.11.10. My intuition for the rest that is mentioned in the `Security` section of the [Jellyfin 12.0 release notes](https://github.com/jellyfin/jellyfin/releases/tag/v12.0) should be less critical.
