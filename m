From: "friedenberg" <friedenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Review FDR-0002 (nix-mdbook-mandoc) before any implementation work begins
Date: Sat, 02 May 2026 17:36:55 +0000
Message-ID: <515914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515914
X-GitHub-Login: friedenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a **gating issue**. No implementation work on the nix mdbook → mandoc pipeline (no tracer, no `pkgs/build-support/nix-mdbook-mandoc/`, no `pkgs.nix-manual` / `pkgs.buildNixManpages` exposure in `flake.nix`) is to begin until the user has reviewed FDR-0002 and signed off, with or without revisions.

## What to review

**FDR-0002:** [`docs/features/0002-nix-mdbook-mandoc.md`](../blob/master/docs/features/0002-nix-mdbook-mandoc.md) — committed as `20a5a5953083` on the `bright-cypress` worktree branch. Status `exploring`.

The FDR scopes a build-time pipeline that converts nix's mdbook manual (the ~95 pages outside `command-ref/` and `release-notes/`, collapsed under hybrid granularity rules to ~30 manpages) into mandoc roff, surfaced through this overlay as `pkgs.nix-manual` and the reusable `pkgs.buildNixManpages` helper.

## Context (already merged)

**Predecessor commit:** `bc09e11ab802` — `flake: expose nix.man as packages.<system>.nix-man`. That commit covers nix's command-reference manpages (`nix-build(1)`, `nix-store(1)`, `nix.conf(5)`, `nix-daemon(8)`); FDR-0002 covers everything else in the upstream mdbook.

**Sibling FDR for philosophical context:** [`docs/features/0001-numtide-go2nix-overlay-builder.md`](../blob/master/docs/features/0001-numtide-go2nix-overlay-builder.md). The codegen-as-Nix-derivation philosophy that motivates FDR-0002's build-time-only stance (no rendered roff checked into git).

## Reviewer attention requested on

- **`buildNixManpages` shape.** The example function call in the FDR is illustrative — parameter names like `src`, `pname` are guesses, not committed API. Confirm the direction is right before any implementation freezes the signature.
- **"Long page name" limitation paragraph.** Names like `nix-manual-protocols-json-store-object-info(5)` are unwieldy. The paragraph is opinion-shaped — may need softening or strengthening depending on how usable those names actually feel in practice.
- **Promotion criteria phrasing.** Borrows vocabulary from FDR-0001. The risks are different (FDR-0001 has real upstream-churn from numtide; FDR-0002's risk is converter quality and mdbook directive coverage). Confirm the cadence matches FDR-0002's actual failure modes.

## Definition of done

Resolution is a comment on this issue with one of:

1. **accepted as-is — proceed to tracer.** Issue closes; the tracer (`language/` subtree, per FDR-0002's `exploring → proposed` criterion) gets filed as a separate issue.
2. **accepted with revisions.** Revisions filed against this issue or as separate issues. Stays open until the FDR is amended and the user re-confirms.
3. **rejected, do X instead.** Closes with the alternative direction recorded.

`Closes #N` doesn't apply here — closure is by review comment, not by a merging commit.

—
:clown: Filed by [Clown](https://github.com/amarbel-llc/clown) on behalf of the user.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515914
