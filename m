From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/acme-proxy: init module
Date: Sun, 04 Oct 2026 03:29:38 +0000
Message-ID: <570035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570035
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS module half of the acme-proxy 0.5.0 addition.

Depends on NixOS/nixpkgs#570017 (`acme-proxy: init at 0.5.0`).

Until that PR merges, `pkgs.acme-proxy` does not exist on `master` and
`ofBorg` will report evaluation failures for the new module — this is
expected and will go green automatically on the next push once #570017
lands. A force-push or rebase is not required; `ofBorg` re-runs on
every regular push.

The module follows upstream's `config.toml.example` schema at v0.5.0
(three listeners: ACME / admin / metrics; `[profiles.<name>]` required;
SQLite by default; auto-generated TLS material under the working
directory on first boot). Hardening matches what is appropriate for a
service holding the CA private key and the SQLite database. The
`settings` option is typed via `pkgs.formats.toml`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570035
base-commit: 41d11e1b44cd563a582376e8f9602e393a2dabf3
