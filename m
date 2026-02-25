From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.hcl primitives for generating HCL-style configs (AST + renderer + expr helpers)
Date: Wed, 25 Feb 2026 08:44:36 +0000
Message-ID: <493947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493947
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bunch of upstream projects use “block + attributes + expressions” configuration languages (HashiCorp HCL2 family, Grafana River/Alloy-style configs, etc). In nixpkgs we usually end up with either:
- raw `'' ... ''` strings (hard to compose/refactor, easy to produce invalid syntax), or
- JSON equivalents when upstream supports them (works sometimes, but often diverges from the native language and still needs escape hatches for expressions).

I couldn’t find an existing nixpkgs issue proposing shared primitives for this; the closest relevant discussion is the Grafana Alloy module PR, which explicitly dropped config management because the Alloy/River config “is not really possible to express in Nix”.
- https://github.com/NixOS/nixpkgs/pull/318306

## Proposal (primitives-first)
Add a small, schema-agnostic library for *authoring and rendering* HCL-style configuration files:

- `lib.hcl` provides a minimal structural AST:
  - `Body`: a sequence of “items” (attributes and blocks)
  - `Block`: `{ type; labels = [ ... ]; body; }`
  - Attribute values: rendered from Nix literals *or* an explicit “raw expression” wrapper
- `lib.hcl.render`: deterministic pretty-printer to text (stable output for diffs/reviews)
- `lib.hcl.expr`: escape hatch for raw expressions / traversals / function calls that shouldn’t be quoted
- UX sugar: allow `Body` to be written in a statement-list style so Nix shapes look close to the source language.

This RFC intentionally treats “HCL” as shorthand for the common *structural* model, not as a claim that River/Alloy is a strict subset/superset of HashiCorp HCL. The main goal is a reusable interface that can cover the common denominator, with room for syntax extensions where needed (e.g. dotted block types like `prometheus.scrape`).

## UX sketch
```nix
let H = lib.hcl; in
H.body [
  { log_level = "debug"; }

  (H.block "prometheus.scrape" [ "app" ] [
    { targets = [ { "__address__" = "localhost:9090"; } ]; }

    (H.block "basic_auth" [ ] [
      { username = "admin"; password = H.expr ''sys.env("ADMIN_PASSWORD")''; }
    ])
  ])
]
```

## Non-goals (at least initially)
- No schema-aware decoding/validation (HCL family is schema-driven; this is about syntax + structure)
- No expression evaluation (only printing raw expressions when explicitly requested)
- No lossless round-tripping (comments/whitespace preservation can be a later/optional effort)
- Not a general “secrets management” solution (but `expr` should make it easy to reference env/files at runtime)

## Optional follow-ups (not required for MVP)
- A `pkgs.formats.*` wrapper (similar to other formats in nixpkgs) so modules can expose `settings`-style options cleanly.
- A parser (`lib.hcl.parse`) for “import then patch” workflows, if there’s interest (separate scope).

## Prior art in nixpkgs (examples of current pain / workarounds)
- Alloy module avoids config mgmt: https://github.com/NixOS/nixpkgs/pull/318306
- Vault generates `vault.hcl` via raw strings: `nixos/modules/services/security/vault.nix`
- OpenBao generates `openbao.hcl.json` via JSON: `nixos/modules/services/security/openbao.nix`
- Vault agent/consul-template use JSON and note “Resulting format is JSON not HCL”: `nixos/modules/services/security/vault-agent.nix`
- Settings-format precedent: `pkgs/pkgs-lib/formats.nix`

## Questions for maintainers/community
- Is a shared `lib.hcl` renderer+helpers library something nixpkgs wants to maintain?
- Preferred naming/location: `lib.hcl` vs a more neutral name (e.g. “block config” primitives)?
- Should MVP be “renderer + helpers only”, leaving parsing for later?
- What level of syntax strictness should MVP enforce (strict HCL2 vs allow some extensions needed by River/Alloy)?

If there’s interest, I can put together a small PR implementing the core AST + renderer + a few helpers + `lib/tests`, and then follow up separately with a first consumer (likely a small NixOS module improvement).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493947
