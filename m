From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sat, 26 Jul 2025 17:00:45 +0000
Message-ID: <426401.c3122159203@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3122159203
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes take forever to hit the non-head branches anyway, meaning that this is likely going to take about a week until it lands in *nixos-unstable* even after getting merged into *master*, so taking the shortcut there probably won't benefit you that much. Besides, right now this affects people running *nixos-unstable* (it is *unstable* after all). If something broke your setup, then wait a week or two before bumping your channel and you'll be fine. On the other hand if there's some specific newer package for something else that you require earlier, you can always pull in that one package from a newer nixpkgs version anyway, that's one of the biggest benefits of Nix.
And looking at the other side, those actually running Ceph *really* do require stability, so pushing two different versions increases the risks of actual data loss for those people, which I think is somewhat disproportional to the benefits of getting updates a week earlier.

somewhat unhinged vent
Not to be That Guy, but the version bump of snappy originally broke ceph, and by extension samba4Full, as did the previous scipy and arrow-cpp bumps.
While I understand your desire to get the fixes as soon as possible, with the amount of externally induced breakages we've seen so far I don't think it's worth jumping through hoops to get the *nixos-unstable* branch of all things in a better shape faster.
At this point I'm tired enough of this, and I haven't even been a maintainer for long, that I think mitigating users' anger is counter to the end-goal of having less breakage, since angry users are the most convincing arguments for other maintainers not to break this package to begin with.

Again, I'm tired and out of spoons (for non nixpkgs related reasons, dw), so this is by no means reflecting the stance of the wider maintainer base, but instead of asking us to put in more work it'd be more sustainable to tell the people who introduced the breakage to put in more work by checking breakage before merging, even if it's "just" *master* and *nixos-unstable* which are affected.
To be fair though, the snappy people couldn't have seen the breakage since ceph was broken due to scipy at the time, but that's just highlighting the wider issue (read: scipy shouldn't have broken ceph either), however the snappy people *could* have seen the extensive four-line fetchpatch comment before just.… removing the patch.

I've seen similar things during some ZHF phases where major versions with known breaking changes were merged by a single person without review while breaking several other packages during the "no breaking changes" phase of the release.
And that affected the ongoing NixOS release, not just *nixos-unstable*.

If we keep working around this and minimizing impact on our end we're not just not helping reduce the occurrences of such incidents, but we're also burning ourselves out on behalf of those pushing the breaking changes.

I'm not saying there shouldn't be any breaking changes, some are fine, but the past two years or so working on (or at least being vaguely involved with) nixpkgs I've just seen a tad too many of them.
