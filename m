From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: fix pkgsStatic itemize test failure
Date: Fri, 03 Jul 2026 17:49:22 +0000
Message-ID: <537498.c4878433042@nixpkgs.nixlore.dev>
In-Reply-To: <537498@nixpkgs.nixlore.dev>
References: <537498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537498#issuecomment-4878433042
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## nixpkgs-review

Workflow run (x86_64-linux via lucasew/nixcfg): https://github.com/lucasew/nixcfg/actions/runs/28676777025

**Args:** `-p pkgsStatic.rsync`
**Base:** `master` @ `c1f215aff8fd` (rebased off staging after switching to a conditional `configureFlags` entry so native `rsync` is unchanged)

Status: **failure** (workflow / eval — not a demonstrated package regress)

Re-dispatched after removing Magic Nix Cache (prior run: https://github.com/lucasew/nixcfg/actions/runs/28675918254). Same symptom without the cache action.

### What the runner did
- Eval + `review-shell` finished in seconds; **no static toolchain build** ran.
- Report: `pkgsStatic.rsync` failed; artifact log is **0 bytes**.
- Follow-up error from nixpkgs-review:
  `error: build log of '/nix/store/bja6zybyzjln2glllxy59gm3sll71ll0-rsync-static-x86_64-unknown-linux-musl-3.4.4.drv^*' is not available`
- That drv path is the **same** one that builds cleanly locally, so the attr eval'd to the right derivation; the runner never produced a build log (typical when `nix-eval-jobs` marks the attr failed/broken under `--max-memory-size 4096` / `--no-allow-import-from-derivation` before `nix build`).
- Runner used `nixpkgs-review` **3.8.0** (`nix build`); local success used **3.9.0** (`nom build`).

Uploaded Actions report:
```
## `nixpkgs-review` result
Command: `nixpkgs-review pr 537498 --package pkgsStatic.rsync`
Commit: `c1f215aff8fd0051618054f2324d3de844514a61`

### `x86_64-linux`
:x: 1 package failed to build:
- pkgsStatic.rsync
```
### Local (x86_64-linux)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537498 --package pkgsStatic.rsync`
Commit: `c1f215aff8fd0051618054f2324d3de844514a61`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pkgsStatic.rsync
