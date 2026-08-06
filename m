From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] makeBinaryWrapper: fix read past NUL
Date: Thu, 06 Aug 2026 22:24:52 +0000
Message-ID: <550018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550018
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #541663 to staging-26.05 (staging like the original: makeBinaryWrapper changes are mass rebuilds — the master PR #541658 was redirected to staging for the same reason).

`set_env_prefix` reads past the NUL terminator when the prefixed directory is the last element of the variable's existing value: the removal arithmetic skips a separator that does not exist there, and since environ strings are contiguous, the neighbouring environment string gets spliced into the value. Regression from #451031, so 26.05 has carried it since release. Seen in the wild via gnome-session's wrapper leaving `GIO_EXTRA_MODULES=<module dirs>:GTK_PATH=<the entire GTK_PATH value>` in the session; reproduced on 26.05 with a wrapper around coreutils `env`.

Conflict resolution: the `pkgs/test/make-binary-wrapper/*/*.c` golden files are generated, and the staging versions carry other staging-only generator changes — so the goldens were regenerated on this branch with the patched generator. That also required regenerating `suffix/suffix.c`, which the original PR did not need to touch on staging but which diverges here. The generator change itself cherry-picked clean.

Tested: all native golden tests (`tests.makeBinaryWrapper.*\`, including the new `prefix-dedup-last`) build green on x86_64-linux. The `cross` test needs an uncached cross toolchain on this branch and was left to Hydra.

Backport prepared with Claude Code (Claude Fable 5).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550018
base-commit: ea6e4ef5faccc1d1b5972032a496aa2f403f4c0e
