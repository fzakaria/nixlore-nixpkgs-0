From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typedb, typedb-console, nixos/typedb: init at 3.13.0
Date: Sun, 20 Sep 2026 18:05:49 +0000
Message-ID: <565068.c5751626363@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068#issuecomment-5751626363
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Status: ready for review, with one downstream note

All nixpkgs checks on the current head are green (treefmt, parse, vet, commits, eval, shell/docs builds). Remote validation behind this PR:

- x86_64 + aarch64 Linux: `typedb`, `typedb-console`, and both `.tests.version` built green.
- x86_64 Linux service test: `nixosTests.typedb` built and passed (schema/write/read, reboot persistence, Console-client assertions) — https://github.com/caniko/nixpkgs-review-gha/actions/runs/35518366159

One precision note for downstream consumers: those runs validated the synthetic merge `26996c2a9` (this head into `66e85384`), not the bare branch head. Consuming the branch head directly surfaced a toolchain gap (`concept` crate needs the newer rustc from the merge base). Downstream is therefore consuming the verified merge content, not the raw head. No auto-merge requested; awaiting ofborg and maintainer review.
