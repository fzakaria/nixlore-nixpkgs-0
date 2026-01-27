From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.0.221 -> 0.1.1
Date: Tue, 27 Jan 2026 02:10:58 +0000
Message-ID: <484186.r3708797643@nixpkgs.nixlore.dev>
In-Reply-To: <484186@nixpkgs.nixlore.dev>
References: <484186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484186#pullrequestreview-3708797643
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent versions of rumdl introduced proptest, and it fails frequently. For example, it failed during the [0.1.0 update in nixpkgs-bot](https://nixpkgs-update-logs.nix-community.org/rumdl/2026-01-26.log) and [nixpkgs-review on GHA](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/21380936595/job/61547476936). It might be flaky on Hydra too.

The configuration in [nextest.toml](https://github.com/rvben/rumdl/blob/v0.1.1/.config/nextest.toml) does not have a profile to skip proptests. Because of this, I think we can skip them in `checkFlags` or just disable `doCheck` for all platforms.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484186`
Commit: `780fd29fc3fead43e334eb3420f3806a8cce1e3a`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rumdl

---

Error logs: `aarch64-linux`

rumdl
<pre>

------------
     Summary [  10.107s] 3927/6681 tests run: 3926 passed, 1 failed, 89 skipped
        FAIL [   0.032s] rumdl::lib rules::formatter_proptest::test_md037_idempotent
warning: 2754/6681 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:10]  3927/6681: 2 running, 3924 passed, 1 failed, 89 skipped
             [ 00:00:00] rumdl::lib s::formatter_proptest::test_md047_idempotent
             [ 00:00:00] rumdl::lib s::formatter_proptest::test_md049_idempotent

error: test run failed</pre>

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- rumdl
