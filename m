From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-valgrind: Ignore empty_tests_not_leak_in_release_mode
Date: Mon, 28 Jul 2025 08:13:00 +0000
Message-ID: <428634.r3061114184@nixpkgs.nixlore.dev>
In-Reply-To: <428634@nixpkgs.nixlore.dev>
References: <428634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428634#pullrequestreview-3061114184
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With the previous `nixpkgs-review` invocation I was actually going to show the issue that still remains with this fix, which is that `cargo-valgrind` reports a leak that a user can do nothing about. (I wasn't aware that `nixpkgs-review` only posts the build result, not the check that is run in the shell afterwards.) To see the issue (which is simply the issue that this PR proposes to ignore in the check phase), run this `nixpkgs-review` invocation, where the test fails.
```
nixpkgs-review pr 428634 -p cargo-valgrind -p cargo --run 'cargo new --lib empty && cd 
empty && cargo valgrind test'
```
As mentioned in https://github.com/NixOS/nixpkgs/issues/428375#issuecomment-3125921626, I'm working on an alternative PR that properly fixes this issue. (Requesting changes to revert my previous approval of this.)
