From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: install seccomp policies and pre-compile per-device BPFs
Date: Thu, 07 May 2026 12:30:01 +0000
Message-ID: <517363.c4397103195@nixpkgs.nixlore.dev>
In-Reply-To: <517363@nixpkgs.nixlore.dev>
References: <517363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517363#issuecomment-4397103195
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right — `jail/build.rs` invokes `compile_seccomp_policy.py` at build time and bakes the resulting `.bpf` programs into the binary, so the install step in the original revision was redundant for the default code path. fb60a5c is still the right design.

The actual problem this PR is trying to fix is *which* policies get compiled in: the upstream `jail/seccomp/<arch>/common_device.policy` lacks `prctl(PR_SET_NAME)` and uses a fixed `MADV_*` allowlist that doesn't include `MADV_GUARD_INSTALL` (102). On Linux ≥ 6.13 with glibc ≥ 2.40, every Rust device proxy that spawns a worker thread dies with SIGSYS during `pthread_create` regardless of whether `--seccomp-policy-dir` is passed.

I've force-pushed the branch to drop the install step entirely and replaced it with a `postPatch` that widens both rules in the source `.policy` files before crosvm's build runs them through `compile_seccomp_policy.py`. Result: the embedded BPFs are correct, no external `share/policy/` install, the derivation output is binary-only as before. The widenings stay conditional alternations (rather than collapsing to `madvise: 1`) so `jail_warden.policy`'s own `madvise:` redefinition still parses — first attempt at the unconditional form failed `compile_seccomp_policy.py` exactly there. Build verified locally.

The branch name is now misleading (`crosvm-install-seccomp-policies` no longer reflects what it does) — happy to retitle the PR or open a new one if that's cleaner; let me know.
