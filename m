From: "FrameAutomata" <FrameAutomata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: add setting for CLI options
Date: Wed, 02 Sep 2026 14:50:20 +0000
Message-ID: <498378.r5091244637@nixpkgs.nixlore.dev>
In-Reply-To: <498378@nixpkgs.nixlore.dev>
References: <498378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498378#pullrequestreview-5091244637
X-GitHub-Login: FrameAutomata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked ee6d12ab onto current master (b5ee5476) — applies cleanly — and evaluated an instance with `options = { preserve-snapshots = true; format = "table"; loglevel = 2; }`:
```
btrbk -c /etc/btrbk/probe.conf snapshot '--format=table' '--loglevel=2' --preserve-snapshots
```
With `options` unset, `ExecStart` is byte-identical to master's. Consistent with that, `nixosTests.btrbk` at this PR's head has the same drvPath as at its base commit (it substituted straight from Hydra), so the change is output-neutral for every existing instance. `--preserve-snapshots`, `--preserve`, and `--format` checked against btrbk 0.32.7's `--help`.

Two non-blocking notes:
- The base is from 2026-03-08 (~106k commits behind). Worth a rebase so ofborg evaluates against current master — it's a clean pick, and master's own removal of the unused `flatten` binding makes your first hunk a no-op now.
- No test instance sets `options`; one line in `nixos/tests/btrbk.nix` would give the new code path CI coverage.

(Master has since gained `sshAccess.*.extraArgs` as `listOf str` — different concern, so no conflict, just noting the module now carries both idioms.)

*Disclosure per the Nixpkgs automation/AI policy: this review was drafted with Claude Code (Claude Opus 5); the cherry-pick, evaluations, and flag checks were executed and reviewed by me before posting.*

Reviewed-by: FrameAutomata <FrameAutomata@users.noreply.github.com>
