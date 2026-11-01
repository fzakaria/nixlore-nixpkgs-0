From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Sun, 01 Nov 2026 09:36:16 +0000
Message-ID: <569784.c6555608923@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6555608923
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping this to `0.42.0` requires these changes to land in `master`:

- [x] `litellm`: https://github.com/NixOS/nixpkgs/pull/581105 merged directly
- [ ] `pillow`: 084270a6626c073552c98b0ac31660ada9bf3302 in staging
- [ ] `filelock`: f52cd0fba00f866cfe97dbb701c3e2d73bec9efb, 9798f6637a3a5cf088f35ff5b721c1ae4505c2b4 in staging, causes massive a rebuild
- [ ] `python-discovery`: 3a7d6b3cb3cfcbb877e0bac89ca9679c3c5eb1f6, f382ed2ebe50dc945cdcbc977a3509fcdc3ae2f1 in staging
- [ ] `scikit-learn`: ea9d1fc1531f2c6d93a2d83a9a671fda4bfbc29e, e6fa07ba8caae85922f05f5e8a764ae37763da9f, a9a58bfde78fc4312320029779ccaff08b77aa80 in staging, only needed for its updated dependency constraints
- [ ] `typer`: 30262f24afef268025bc0fa9724e77cd26cd64f1, 7b68a3f2a31ce670db7bc8b5a48f3c09c5dcb258, bf1f33ba079a4bda547538c88169f6eb711cab3e, f1f84ef5f2245e830b2afc161c1c50b43ad6b252 in staging, to fix a test failure
- [ ] `virtualenv`: 02df2798df31afdd17ba0db2c4ddfc7440fa29b4 in staging

I already prepared the updated test exclusions but I'll hold off from updating this PR until those changes land. Most of them are already in `staging-next` and due to land in `master` with https://github.com/NixOS/nixpkgs/pull/580394.
