From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Fri, 16 Jan 2026 16:05:29 +0000
Message-ID: <480141.c3760754654@nixpkgs.nixlore.dev>
In-Reply-To: <480141@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#issuecomment-3760754654
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The test is already broken on `master`; this usually goes unnoticed because CI has a cached successful build.

More specifically, this test (and the docs in general) use:
- docs code from the current tree
- nixpkgs instance from `ci/pinned.json`

This is done so that PRs building the docs don't also need to build fundamentals like stdenv, instead they get a nixpkgs instance that has already been built and cached by hydra.

---

Therefore, due to build caching, the test only gets built by CI when either of these changes:
- The test itself: `doc/tests/manpage-urls.*`
- The file being tested: `doc/manpage-urls.json`
- The `ci/pinned.json` nixpkgs revision

Due to the nature of the test, it is possible for URLs to become broken without any of the above changing. In this scenario, we only notice the test failure when we eventually cause a rebuild. That is what seems to be what's happened here.

---

Even if the docs _weren't_ using a pinned nixpkgs instance, the same scenario can occur, we'd just see it more often whenever any unrelated PR causes a rebuild and unveils a latent test failure.
