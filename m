From: "abdurrahman-nexthop" <abdurrahman-nexthop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dts-lsp: fix cargoHash
Date: Fri, 02 Oct 2026 23:15:16 +0000
Message-ID: <569613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569613
X-GitHub-Login: abdurrahman-nexthop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`dts-lsp` currently fails to build on master. The 0.1.5 -> 0.1.7 bump in 47c86ae5 updated `version` and `src` but kept the `cargoHash` from 0.1.5, so the vendor dir no longer matches the source's `Cargo.lock`:

```
ERROR: cargoHash or cargoSha256 is out of date

Cargo.lock is not the same in /build/dts-lsp-0.1.7-vendor
```

0.1.6 and 0.1.7 pulled in dependencies (`zmij`, `syn` 3.0.6) that are absent from the vendored lock. This updates `cargoHash` to the value for the 0.1.7 lock.

## Things done

- Built on platform(s): x86_64-linux
- `nix-build -A dts-lsp` succeeds with the new hash; the resulting `bin/dts-lsp` starts and serves a devicetree workspace.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569613
base-commit: 89cd1df217287250b37e22c18aac8264844039f8
