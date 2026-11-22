From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flang: use default llvmPackages, mark LLVM 20 flang broken
Date: Sun, 22 Nov 2026 11:02:58 +0000
Message-ID: <591331.c7078185112@nixpkgs.nixlore.dev>
In-Reply-To: <591331@nixpkgs.nixlore.dev>
References: <591331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591331#issuecomment-7078185112
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux review (x86_64-linux) confirms the expected behavior:

* `flang` 21.1.8 from the default LLVM packages is available; it was fetched from the binary cache, so nothing had to be rebuilt.
* `flang_20` is skipped as broken, as intended, instead of aborting with an error because of the missing `flang-rt` directory.
* No other packages failed, and no additional rebuilds were required.

The review took about 6 minutes, since the LLVM 21 derivations were already in the binary cache. This also confirms the statement in the PR that no additional rebuilds are triggered.

The results match the Darwin results given in the PR description.

Regarding #588122: both PRs touch `flang-rt/default.nix`, but in different places. The changes there to the driver patches and the `flang-rt` copy calls address a separate issue, and the two PRs merge without conflicts.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591331`
Commit: `a23bf636db334c1c8d710ed10b094370cca57ff9`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- flang_20

  :white_check_mark: 1 package built:

- flang

---

This comment was written by me in German and machine-translated.
