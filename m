From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.0.169 -> 0.0.181
Date: Sun, 23 Nov 2025 17:01:36 +0000
Message-ID: <464300.r3497893366@nixpkgs.nixlore.dev>
In-Reply-To: <464300@nixpkgs.nixlore.dev>
References: <464300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464300#pullrequestreview-3497893366
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `checkPhase` on `aarch64-darwin` is not stable.

Version 0.0.181 showed an error for the test `rumdl::perf_regression_issue_148`.
But, this error might not be because of this version. The test results on Hydra for aarch64-darwin are also flaky.

Since it is stable well on Tier 1 Linux, I think this result is not a blocker. However, we might need another PR to skip some tests.
```console
> hydra-check rumdl --arch x86_64-linux
Build Status for nixpkgs.rumdl.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.rumdl.x86_64-linux
✔  rumdl-0.0.169  2025-11-23  https://hydra.nixos.org/build/314274035
✔  rumdl-0.0.169  2025-11-13  https://hydra.nixos.org/build/313257751
✔  rumdl-0.0.169  2025-11-11  https://hydra.nixos.org/build/312862313
✔  rumdl-0.0.166  2025-11-06  https://hydra.nixos.org/build/312650531
✔  rumdl-0.0.166  2025-10-29  https://hydra.nixos.org/build/311369321
✔  rumdl-0.0.166  2025-10-26  https://hydra.nixos.org/build/311268689
✔  rumdl-0.0.162  2025-10-22  https://hydra.nixos.org/build/310484180
✔  rumdl-0.0.162  2025-10-19  https://hydra.nixos.org/build/310277129

> hydra-check rumdl --arch aarch64-linux
Build Status for nixpkgs.rumdl.aarch64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.rumdl.aarch64-linux
✔  rumdl-0.0.169  2025-11-13  https://hydra.nixos.org/build/313257742
✔  rumdl-0.0.169  2025-11-11  https://hydra.nixos.org/build/312862310
✔  rumdl-0.0.166  2025-11-06  https://hydra.nixos.org/build/312650530
✔  rumdl-0.0.166  2025-10-29  https://hydra.nixos.org/build/311369320
✔  rumdl-0.0.166  2025-10-25  https://hydra.nixos.org/build/311268691
✔  rumdl-0.0.162  2025-10-22  https://hydra.nixos.org/build/310484177
✔  rumdl-0.0.162  2025-10-19  https://hydra.nixos.org/build/310277128

> hydra-check rumdl --arch x86_64-darwin
Build Status for rumdl.x86_64-darwin on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/rumdl.x86_64-darwin
✔              rumdl-0.0.169  2025-11-14  https://hydra.nixos.org/build/313521374
✔              rumdl-0.0.169  2025-11-12  https://hydra.nixos.org/build/312835717
⏹ (Cancelled)  rumdl-0.0.169  2025-11-10  https://hydra.nixos.org/build/312785012
✔              rumdl-0.0.166  2025-11-05  https://hydra.nixos.org/build/312583797
✔              rumdl-0.0.166  2025-10-30  https://hydra.nixos.org/build/311463511
✔              rumdl-0.0.166  2025-10-26  https://hydra.nixos.org/build/311285475
✔              rumdl-0.0.166  2025-10-24  https://hydra.nixos.org/build/311239752
✔              rumdl-0.0.162  2025-10-23  https://hydra.nixos.org/build/310739353
✖ (Failed)     rumdl-0.0.162  2025-10-19  https://hydra.nixos.org/build/310250001
✔              rumdl-0.0.162  2025-10-19  https://hydra.nixos.org/build/310246260

> hydra-check rumdl --arch aarch64-darwin
Build Status for rumdl.aarch64-darwin on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/rumdl.aarch64-darwin
✔                      rumdl-0.0.169  2025-11-14  https://hydra.nixos.org/build/313521363
✖ (Failed)             rumdl-0.0.169  2025-11-12  https://hydra.nixos.org/build/312835719
⏹ (Cancelled)          rumdl-0.0.169  2025-11-10  https://hydra.nixos.org/build/312785011
✔                      rumdl-0.0.166  2025-11-05  https://hydra.nixos.org/build/312583796
✔                      rumdl-0.0.166  2025-10-30  https://hydra.nixos.org/build/311463510
✖ (Dependency failed)  rumdl-0.0.166  2025-10-26  https://hydra.nixos.org/build/311285477
✔                      rumdl-0.0.166  2025-10-24  https://hydra.nixos.org/build/311239751
✔                      rumdl-0.0.162  2025-10-22  https://hydra.nixos.org/build/310739347
✖ (Failed)             rumdl-0.0.162  2025-10-19  https://hydra.nixos.org/build/310250003
⏹ (Cancelled)          rumdl-0.0.162  2025-10-19  https://hydra.nixos.org/build/310246261
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464300`
Commit: `10668e3b11e445fa6ffa22b818f127ff6c36f54d`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- rumdl

---

Error logs: `aarch64-darwin`

rumdl
<pre>    test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 6 filtered out; finished in 0.10s

        FAIL [   0.114s] rumdl::perf_regression_issue_148 test_md027_linear_complexity
  Cancelling [ 00:00:51] =======&gt; 4257/4388: 2 running, 0 passed, 0 skipped
             [ 00:00:00] rumdl::pyproject_config_tests xplicit_config_precedence
             [ 00:00:00] rumdl::pyproject_config_tests ebab_vs_snake_case_config

warning: 131/4388 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:51] =======&gt; 4257/4388: 2 running, 0 passed, 0 skipped
             [ 00:00:00] rumdl::pyproject_config_tests xplicit_config_precedence
             [ 00:00:00] rumdl::pyproject_config_tests ebab_vs_snake_case_config

error: test run failed</pre>

Reviewed-by: kachick <kachick@users.noreply.github.com>
