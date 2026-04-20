From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.postgresql-simple-postgresql-types: unbreak
Date: Mon, 20 Apr 2026 10:20:21 +0000
Message-ID: <511706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511706
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Follows #511704. Once `postgresql-types` is unbroken, the only reason
`postgresql-simple-postgresql-types` was transitively broken disappears.
Its single test suite uses `testcontainers-postgresql` (docker), so
dontCheck it and drop its entry from `transitive-broken.yaml`.

`hasql-postgresql-types` stays in transitive-broken.yaml because it
also depends on the still-broken `hasql-mapping`.

> Note: this PR is stacked on #511704. The first commit is from that
> PR; after #511704 merges I'll rebase this onto `haskell-updates` so
> only the single postgresql-simple-postgresql-types commit remains.

## Things done

- [x] ofBorg / haskell-updates CI

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511706
base-commit: d3ae395950eba20626f8c116aead61e8c41e1601
