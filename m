From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.{matrix,mosaic,toffee}:_0.2.0_?= =?utf-8?q?=E2=86=92_0.3.0?=
Date: Sun, 22 Nov 2026 10:38:21 +0000
Message-ID: <590396.c7077921890@nixpkgs.nixlore.dev>
In-Reply-To: <590396@nixpkgs.nixlore.dev>
References: <590396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590396#issuecomment-7077921890
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the update together with #591285 on aarch64-darwin. For this, both PRs were merged on top of the current master.

With both changes, all seven packages build successfully:

* `matrix` 0.3.0
* `mosaic` 0.3.0
* `toffee` 0.3.0
* `console`
* `console-eio`
* `k7`
* `nixtamal`

All tests are green. For `matrix`, for example, 429 and 137 tests pass successfully.

I also tested the update without #591285. In this case, `matrix` 0.3.0 fails with exactly two failed tests:

* `SIGTSTP stops the job`
* `continued in the background, it stops again`

Since `matrix` cannot be built as a result, `mosaic`, `console`, `console-eio`, `k7` and `nixtamal` fail as well.

So the two PRs are compatible with each other, and #591285 remains necessary for the update to 0.3.0 too. The `sed` change still applies, since the tests in question are still present unchanged in `test_runtime_pty.ml`. The order of the merges therefore does not matter.

One small remark: the PR title still contains "ocamlPackages.matrix: disable signal tests on Darwin", although the corresponding commit has since been removed. Maybe it would make sense to adjust the title.

So far I have only tested on aarch64-darwin. Linux is already covered by the review of #591285, but still based on matrix 0.2.0.

---

This comment was written by me in German and machine-translated.
