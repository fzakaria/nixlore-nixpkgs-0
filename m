From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Thu, 10 Sep 2026 01:20:29 +0000
Message-ID: <543078.c5611221654@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#issuecomment-5611221654
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jfly thanks for the review so far. Below are just cliff notes / brain dump after a good 2h walk I had mulling over your comment. 

---

I share the concern: tests should not tie themselves to implementation. They shouldn't need to "call xdotool", instead they should "press a button". Not "capture X11 buffer" but "capture display". Not "capture alsa stream" but "capture sound". But I don't think this should be characterized as "more like hardware", to the contrary - it would abstract hardware (its kernel interfaces) away.

Then you could have the same test execut-able on multiple backends - the list of which could be determined per test case, based on what the particular test case *needs* (think of a test case *claiming* it needs a screenshot *capability* - you can then have the test driver transparently routing the test execution to the first *preferred* backend that *provides* these *capabilities* - or allow the user to pick the backend if necessary).

I find the fact that nspawn tests can't be executed on Darwin (while qemu tests can) an instance of test interface leakage.

I'd argue it's a mistake that the interface to define test machines (nodes) is different depending on the target backend.

When I'm on Linux, I want my tests execute with nspawn backend - if the backend satisfies the test needs.

When I'm on Darwin, I don't actually care if my test case doesn't execute as nspawn, but I care that I no longer can run the test at all. *This is a regression.* I'd want my test framework to transparently fallback to a preferred backend for the platform (that would match capabilities required by the test case).

I can expand on this further later (probably in a document - do we practice rfcs here?), but these are my initial thoughts. Note that I'm happy to pursue a new design / interface / abstraction language for this direction, but it's a lot of work - on both the author and reviewer sides - so we'd need to define and agree on the direction *before* I spend more time on this topic. 

Let me know if the above makes any sense.
