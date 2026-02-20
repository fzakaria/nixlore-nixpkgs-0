From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Go Ethereum Improperly Validates the ECIES Public Key in RLPx Handshake
Date: Fri, 20 Feb 2026 07:43:38 +0000
Message-ID: <492392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492392
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26315](https://nvd.nist.gov/vuln/detail/CVE-2026-26315)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0286)
- affected package maintainers: cc @asymmetric, @RaghavSood

## Description

go-ethereum (Geth) is a golang execution layer implementation of the Ethereum protocol. Prior to version 1.16.9, through a flaw in the ECIES cryptography implementation, an attacker may be able to extract bits of the p2p node key. The issue is resolved in the v1.16.9 and v1.17.0 releases of Geth. Geth maintainers recommend rotating the node key after applying the upgrade, which can be done by removing the file `<datadir>/geth/nodekey` before starting Geth.

Affected packages
- `go-ethereum` (1.16.5@nixos-25.11, 1.16.8@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/ethereum/go-ethereum/security/advisories/GHSA-m6j8-rg6r-7mv8
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492392
