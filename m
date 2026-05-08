From: "Yus314" <Yus314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Fri, 08 May 2026 01:00:05 +0000
Message-ID: <504588.c4402324029@nixpkgs.nixlore.dev>
In-Reply-To: <504588@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#issuecomment-4402324029
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 sorry for the long pause — kasane v0.6.0 just shipped on the upstream side and I've updated this PR accordingly.

## What changed

- **History rewritten** to 2 clean commits (the previous `style: ...` conventional-commit subject is gone — that was the original `Lint / commits` blocker):
  1. `maintainers: add yus314`
  2. `kasane: init at 0.6.0`
- **Version bumped** 0.4.0 → 0.6.0 with fresh hashes:
  - `src.hash` = `sha256-1RyZfIRLviW3PTfQn7uTpt6OEtgrbZu6LFFIUVC+Wwc=`
  - `cargoHash` = `sha256-WQEpg5+AxpgsldKcYkfMEx0SSXHfnU6H1pXXiXPLQN8=`
- **Rebased** onto current `master` (`b36db95`)
- **`__structuredAttrs = true;`** added per the new `Lint / nixpkgs-vet` requirement
- Reviewer feedback from the 0.4.0 round preserved (alphabetical `nativeBuildInputs`/`buildInputs`, no explicit `platforms`)

## CI status

23 checks total: **21 SUCCESS, 2 SKIPPED, 0 FAILURE** ✅

## Upstream changelog (v0.4.0 → v0.6.0)

- v0.5.0: Declarative widget system, KDL configuration (`kasane.kdl`), `kasane init` CLI
- v0.6.0: WIT 3.0 plugin ABI (Composable Lenses, first-class Selection/Time/History API per ADR-035), Display Algebra (ADR-034 + ADR-037), Plugin Authoring Path Consolidation (ADR-038), Parley text-stack closure (warm 56.7 µs at 80×24)

Test suite is now ~2828 tests at v0.6.0 (was ~1400 at 0.4.0). Release notes: https://github.com/Yus314/kasane/releases/tag/v0.6.0

## Ask

Could you run `nixpkgs-review pr 504588` again when you have cycles? My local nix-build (aarch64-darwin, M1) produces a working `kasane 0.6.0+gui` binary against this expression, but I'd appreciate confirmation on the linux side.

Thanks!
