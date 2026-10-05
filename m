From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Git v3 release schedule planning
Date: Mon, 05 Oct 2026 10:33:23 +0000
Message-ID: <570457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570457
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git v3 breaking changes tracking issue: #567918 

Git v3 is tentatively expected in spring 2027. [RFC 80][] expects a NixOS release in May 2027. It seems likely that these two release dates will be sufficiently close together that we'll want to be a bit careful about what we do when. Preliminary testing per #567771 shows there are likely to be breaking changes for at least some key parts of Nixpkgs/NixOS infrastructure, including but not limited to `fetchgit`.

As of right now, I don't think we need a final plan here: the Git v3 release date isn't yet fixed at all, and it's not impossible the NixOS release dates might be changed between now and then too.  However, I think it's worth thinking about plans and expectations early.

My tentative proposal:

- Once NixOS 26.11 has been branched off (scheduled for 16 November 2026 per #567567), create versioned aliases `git2{Minimal,,SVN,Full}` pointing to the corresponding `git*` packages.  These get documented as the escape hatch for anyone who needs to avoid the Git v3 breaking changes.
- Once Git v3 is released (or possibly as soon as it has a release candidate), create `git3{Minimal,,SVN,Full}` packages  that point to the new release.
- We treat the unversioned `git{Minimal,,SVN,Full}` as [release critical packages][]. Based on [the RFC 85 schedule][RFC 85], if there is sufficient time between Git v3 and NixOS 27.05, we might be able to point the unversioned packages at Git v3, but I expect it's more likely we'll release NixOS 27.05 with the `git*` packages using Git v2, and bump to Git v3 once NixOS 27.05 has been branched off.
- Subject to the previous bullet, we move the unversioned `git*` packages (and therefore `fetchgit` _et al._) to use Git v3 as soon as we have a reasonable belief we have either mitigated or documented all the breaking changes.

Alternatives / other options. Not all of these are mutually exclusive with the proposal above!

- Formally add `git*` as [release critical packages][] for future releases in general. I expect this isn't necessary because this sort of change in Git is thankfully rare, so there's very little benefit in return for the extra work it'll add every release.

- Keep the existing `git*` packages, or at least the ones used by `fetchgit` and other bits of very key infrastructure, pinned to v2. There seems to be an expectation that there'll be reasonable community support for Git v2.99 -- the final version of Git without the breaking changes -- for at least a few years after v3 is released. This feels like it's just delaying the inevitable to me, but maybe it's worth it to see how other OSS projects handle the Git v3 breaking changes.
 
- Don't treat Git as a critical package at all, and just take updates ASAP. [What could possibly go wrong?](https://y.yarn.co/8bdc3978-f302-4e5f-809e-d85ffc59a2a2_text.gif)

Tagging relevant parties:

* Git maintainers: @wmertens @kashw2 @me-and @philiptaron @zivarah 
* Release managers:
    * 26.11 @Scrumplex @yayayayaka (I expect this will have no direct impact on you, but you might want to be aware of what's coming up for your successors…)
    * 27.05 TODO once they've been announced
* Others: @winterqt ...?

[RFC 80]: https://github.com/NixOS/rfcs/blob/master/rfcs/0080-nixos-release-schedule.md "RFC 80: NixOS release schedule"
[RFC 85]: https://github.com/NixOS/rfcs/blob/master/rfcs/0085-nixos-release-stabilization.md "RFC 85: NixOS release stabilization"
[release critical packages]: https://nixos.github.io/release-wiki/Release-Critical-Packages.html "NixOS release wiki: Release Critical Packages"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570457
