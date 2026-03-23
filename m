From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cryptomator: Hub unlocking accepts plaintext HTTP and unvalidated endpoint schemes
Date: Mon, 23 Mar 2026 12:55:28 +0000
Message-ID: <502619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502619
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32309](https://nvd.nist.gov/vuln/detail/CVE-2026-32309)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0728)
- affected package maintainers: cc @bachp, @gepbird

## Description

Cryptomator encrypts data being stored on cloud infrastructure. Prior to version 1.19.1, the Hub-based unlock flow explicitly supports hub+http and consumes Hub endpoints from vault metadata without enforcing HTTPS. As a result, a vault configuration can drive OAuth and key-loading traffic over plaintext HTTP or other insecure endpoint combinations. An active network attacker can tamper with or observe this traffic. Even when the vault key is encrypted for the device, bearer tokens and endpoint-level trust decisions are still exposed to downgrade and interception. This issue has been patched in version 1.19.1.

Affected packages
- `cryptomator` (1.18.0@nixos-25.11, 1.18.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/cryptomator/cryptomator/security/advisories/GHSA-vv33-h7qx-c264
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502619
