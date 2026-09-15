From: "LarsArtmann" <LarsArtmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: parsedmarc module: host-less [elasticsearch] section with provision.elasticsearch = false breaks parsedmarc 11 startup
Date: Tue, 15 Sep 2026 18:18:00 +0000
Message-ID: <563651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563651
X-GitHub-Login: LarsArtmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`services.parsedmarc` with `provision.elasticsearch = false` (the default) still renders an `[elasticsearch]` section without a `hosts` key into the runtime ini, and parsedmarc 11 refuses to start:
```
ConfigurationError: hosts setting missing from the elasticsearch config section
```
(unit exits 255 at start — parsedmarc's `cli.py` rejects any section that is present AND hosts-less.)

The section survives the module's empty-value filter because two option defaults are non-empty unconditionally:
```nix
# nixos/modules/services/monitoring/parsedmarc.nix:363-376
ssl = lib.mkOption {
  type = lib.types.bool;
  default = false;                    # false survives the null/[]/{} filter
};
cert_path = lib.mkOption {
  type = lib.types.path;
  default = config.security.pki.caBundle;  # a path survives too
};
```
`hosts` defaults to `[]` and its `apply` maps that to `null`, so `hosts` itself IS filtered out — leaving exactly the present-but-hosts-less shape parsedmarc rejects.

Verified live on `eaad089` (NixOS 26.11 pre, parsedmarc 11.0.1): rendered ini carries `[elasticsearch]` with `ssl=False` + `cert_path=<CA bundle>` and no `hosts`; the unit exits 255 and stays failed (the module ships no `Restart` policy) until the section is stripped. Re-checked against the module source on master today (2026-09-15) — the defaults and the `filterAttrsRecursive` filter are unchanged, so this is not stale.

Minimal repro:
```nix
services.parsedmarc = {
  enable = true;
  settings.imap = {
    host = "imap.example.com";
    user = "dmarc@example.com";
    password._secret = "/run/secrets/dmarc-imap";
  };
  # provision.elasticsearch defaults to false - nothing else needed
};
```
## Fix / Proposal

1. Only materialize `elasticsearch.ssl`/`.cert_path` when ES is actually provisioned — e.g. default them to `null` behind `mkIf cfg.provision.elasticsearch`, or
2. drop the whole `[elasticsearch]` section in `filteredConfig` when `cfg.provision.elasticsearch && cfg.settings.elasticsearch.hosts == []`.

💘 Generated with Crush

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563651
