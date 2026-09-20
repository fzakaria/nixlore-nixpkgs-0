From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typedb, typedb-console, nixos/typedb: init at 3.13.0
Date: Sun, 20 Sep 2026 15:49:33 +0000
Message-ID: <565068.c5750854457@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068#issuecomment-5750854457
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Validation update (PR head 66d42893ca51)

Implemented the review findings:

- Enabled `__structuredAttrs` in both Rust packages.
- Replaced TypeQL shell pipelines with Console script files and direct output assertions.
- Split listen addresses into typed host/port options; firewall ports are derived from those options.
- Escaped systemd arguments with `utils.escapeSystemdExecArgs`.
- Registered `nixosTests.typedb` in `nixos/tests/all-tests.nix`.
- Corrected the vendoring comment and used Console 3 `transaction TYPE DB` syntax.

Focused validation:

- x86_64 Linux: https://github.com/caniko/nixpkgs-review-gha/actions/runs/35513088730
  - 4 built: `typedb`, `typedb-console`, `typedb.tests.version`, `typedb-console.tests.version`
  - Outputs include `/nix/store/g9hwrllc0d4gqmdwyjggv674kf0jdm7x-typedb-3.13.0` and `/nix/store/g6sydn8bigsjcbnw99x0lpg0ymvzc6c1-typedb-console-3.13.0`
- aarch64 Linux: https://github.com/caniko/nixpkgs-review-gha/actions/runs/35513093282
  - 4 built: both packages plus both version checks
- x86_64 Linux service test: https://github.com/caniko/nixpkgs-review-gha/actions/runs/35518366159
  - 1 test built: `nixosTests.typedb`
  - 2 packages built alongside the test: `typedb`, `typedb-console`
  - Covers schema/write/read, reboot persistence, and Console-client assertions.

nixpkgs CI on the current head is green for treefmt, parse, nixpkgs-vet, commits, evaluation, and shell/docs builds. Awaiting ofborg builds and maintainer review; no auto-merge requested.
