From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.raylib-python-cffi.tests: fix the eval
Date: Sun, 18 Jan 2026 00:57:54 +0000
Message-ID: <480960.c3764549970@nixpkgs.nixlore.dev>
In-Reply-To: <480960@nixpkgs.nixlore.dev>
References: <480960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480960#issuecomment-3764549970
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am opened for suggestions to improve theses tests, but I don't see anything other than going all in with a nixosTests + screenshot, which seems super heavy ...and still require you to actually check nothing has gone wrong. I also remember seeing this pattern within another package, so I'm pretty such this isn't the only package doing a test you need to actually run 🤔

I think half the issue is that it is unclear how you expect the tests to be used. If I see a package's `passthru.tests` built successfully, I assume the tests were successful and think no more of it.

When I read the test's impl I was super surprised to see them not validating anything, but instead just re-packaging some scripts from the package's src. I did guess that maybe you intended the test derivation's outputs to be actually ran, but that concept is so unusual it feels like a bug.

---

All of this is separate to the IFD issue; we should never import the content of derivation output files into a nix evaluation, because nixpkgs has a policy against [IFD](https://nix.dev/manual/nix/stable/language/import-from-derivation). It's less bad within passthru tests that aren't typically evaluated, but it is still totally unnecessary when re-packaging can be done in a build script (e.g. using `runCommand`).
