From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typedb, typedb-console, nixos/typedb: init at 3.13.0
Date: Sun, 20 Sep 2026 04:00:41 +0000
Message-ID: <565068.c5747498387@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068#issuecomment-5747498387
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Remote build evidence (nixpkgs-review-gha)

Both packages build from source with unit suites green on both Linux platforms:

- Run: https://github.com/caniko/nixpkgs-review-gha/actions/runs/35485925059 (PR head `33c6d51c9`)
- x86_64-linux: **2 packages built: typedb typedb-console** (unit results in the log, e.g. console 36 passed; server member libs green)
- aarch64-linux: **2 packages built** likewise
- Cache delivery: `https://attic.candee.baby/nixpkgs-review-gha` (public) — `typedb-3.13.0` (`/nix/store/d03mvf55jikfdbzvkrmaaqwjll0y08mc-typedb-3.13.0`, 72.4 MiB) and `typedb-console-3.13.0` (`/nix/store/lqji7p406a6x30f7xijiw674y1q3a988-...`) pushed and substitutable under the published trust key.

Iteration history for reviewers: by-name layout fix, duplicate maintainer dropped, vendor hashes resolved from fixed-output outputs, libclang via `bindgenHook`, full-tree protocol path patch (subdirectory vendoring drops sibling `proto/`), unit gates scoped around the stale `steps`/`http_steps` helpers and via `cargoTestFlags`.

Remaining on my side:
- The `Lint / commits` failure (`2664e9f90` subject lacks a type prefix) needs a history rewrite + force-push; doing that with owner approval, not unilaterally.
- `Lint / nixpkgs-vet` failed on missing KVM on that runner (infra, unrelated to this change).
- Awaiting ofborg package builds and the `nixos/tests/typedb.nix` run for the service test evidence.
