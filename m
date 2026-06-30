From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.54.0 -> 2.55.0
Date: Tue, 30 Jun 2026 20:11:05 +0000
Message-ID: <537119.c4847526002@nixpkgs.nixlore.dev>
In-Reply-To: <537119@nixpkgs.nixlore.dev>
References: <537119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537119#issuecomment-4847526002
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR currently fails to build `gitMinimal`. `git bisect` points to the failure being introduced in <https://github.com/git/git/commit/389c83025dbde15d30d0791281133bf30e45078d>.

That commit is making the test suite stricter about test output, which means these failures are probably valid failures insofar as they're detecting a problem in the Git codebase.  However, the change is the test suite getting stricter, not a regression or a user-facing function that doesn't work.

The relevant bit of the build log is from the end of the `installCheckPhase`, where I see lines like the below:
```
t0450-txt-doc-vs-help.sh                         (Wstat: 0 Tests: 896 Failed: 0)
  Parse errors: Unknown TAP token: "=== TODO: add ==="
                Unknown TAP token: "--- adoc    2026-06-30 19:55:50.281935700 +0000"
                Unknown TAP token: "+++ help    2026-06-30 19:55:50.285889146 +0000"
                Unknown TAP token: "@@ -1,5 +1 @@"
                Unknown TAP token: "-git add [--verbose | -v] [--dry-run | -n] [--force | -f] [--interactive | -i] [--patch | -p]"
Displayed the first 5 of 654 TAP syntax errors.
Re-run prove with the -p option to see them all.
```
So the obvious questions now are what to do about these failures.  Obvious-to-me options:

1. Report the failures to the Git project, get things patched there, then apply the patches locally and/or wait for an upstream release that includes the patches. This is definitely the ideal, but also non-trivial work.
2. Locally patch out the change in <https://github.com/git/git/commit/389c83025dbde15d30d0791281133bf30e45078d>.  I really don't like that as an approach; every patch we have is an additional long-term maintenance burden, and it's the sort of short-term workaround that stays in place for decades.
3. Sidestep the problem by running the test suite without `prove`.  Definitely the path of least resistance, assuming it works, but I don't like it, not least because we presumably decided using `prove` was sensible for a good reason.
