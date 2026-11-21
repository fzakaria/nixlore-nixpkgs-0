From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.{matrix,mosaic,toffee}:_0.2.0_?= =?utf-8?q?=E2=86=92_0.3.0?=
Date: Sat, 21 Nov 2026 16:20:06 +0000
Message-ID: <590396.c7065567876@nixpkgs.nixlore.dev>
In-Reply-To: <590396@nixpkgs.nixlore.dev>
References: <590396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590396#issuecomment-7065567876
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing out the `WINDTRAP_EXCLUDE` environment variable!

I looked into it. Unfortunately, it only accepts a single pattern, but we need to exclude two tests: "SIGTSTP stops the job" and "continued in the background, it stops again".

That's why #591285 removes both tests with `sed` in `postPatch`, on Darwin only.

Since you have already approved #591285, your last commit ("disable signal tests on Darwin") can be dropped here. However, the other PR hasn't been merged yet.

If you would prefer a different solution, for example a shared pattern for both tests or an upstream fix in Windtrap, just let me know.

This text was written by me in German and machine-translated.
