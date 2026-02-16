From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue for zlib
Date: Mon, 16 Feb 2026 11:25:22 +0000
Message-ID: <490999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490999
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed all of a sudden that zlib has several issues and open PRs, so I thought I'd list in a new issue all the PRs and issues with it, so we'll all be a bit more coordinated:

- [x] https://github.com/NixOS/nixpkgs/pull/490608
- [ ] https://github.com/NixOS/nixpkgs/pull/428871
- [x] #480369 (reverted in #491075)
- [ ] https://github.com/NixOS/nixpkgs/pull/366922
- [ ] https://github.com/NixOS/nixpkgs/issues/66658
- [x] https://github.com/NixOS/nixpkgs/pull/66490
- [ ] https://github.com/madler/zlib/pull/394
- [x] https://github.com/NixOS/nixpkgs/pull/491464
- [ ] https://github.com/NixOS/nixpkgs/pull/491862
- [ ] #263750

CC:

- @acid-bong
- @alexfmpe
- @andrew-d
- @doronbehar
- @emilazy
- @Ericson2314
- @GaetanLepage
- @getchoo
- @greg-hellings
- @h0nIg
- @LordGrimmauld
- @marcin-serwin
- @matthewbauer
- @Necoro
- @nh2
- @rhelmot
- @RossSmyth
- @SuperSandro2000

Here are the questions I thought of:

- I too think the static/shared topic is a mess, and I think it is upstream's fault. However I did find 1 package in Nixpkgs that relies on the existence of a `libz.so` and `libz.a`, where the existence of the latter in a separate output makes the closure penalty of it to the rest of Nixpkgs as less severe as possible. The details of this package are described here: https://github.com/NixOS/nixpkgs/pull/490632
- Maybe we should never the less locally include @Ericson2314 's upstream patch  https://github.com/madler/zlib/pull/394 ?
- Maybe it would be nice to add `passthru.tests` that will test zlib properly cross builds to many host platforms, including windows-alike? This way @greg-hellings @getchoo and @alexfmpe will be less worry of breakages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490999
