From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incus OVN TLS verification accepts peer-supplied roots and permits endpoint impersonation
Date: Thu, 07 May 2026 12:20:05 +0000
Message-ID: <517660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517660
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40243](https://nvd.nist.gov/vuln/detail/CVE-2026-40243)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1424)
- affected package maintainers: cc @aanderse, @adamcstephens, @megheaiulian, @herbetom

## Description

Incus is a system container and virtual machine manager. In versions before 7.0.0, broken TLS validation logic in the OVN database connection logic can allow connections to an attacker's OVN database. The OVN client implementations disable Go standard TLS server verification and replace it with custom peer-certificate verification logic. That replacement verifier does not anchor trust in the configured CA certificate. Instead, it constructs the verification root set from certificates supplied by the peer during the handshake, so the configured CA is parsed but not used as the trust anchor for the final verification decision.

In OVN-enabled deployments that use these SSL database connection paths, an attacker able to impersonate or intercept the OVN endpoint on the management network can present a rogue self-signed certificate chain, and Incus will accept this certificate as valid. This issue defeats the intended CA-based trust model for OVN database connections and permits endpoint impersonation by an active attacker in a suitable network position. This issue is fixed in version 7.0.0.

## References

- [https://github.com/lxc/incus/security/advisories/GHSA-c839-4qxr-j4x3](https://github.com/lxc/incus/security/advisories/GHSA-c839-4qxr-j4x3) (`x_refsource_CONFIRM`)
- [https://github.com/lxc/incus/blob/v6.22.0/internal/server/network/ovn/ovn_icnb.go](https://github.com/lxc/incus/blob/v6.22.0/internal/server/network/ovn/ovn_icnb.go) (`x_refsource_MISC`)
- [https://github.com/lxc/incus/blob/v6.22.0/internal/server/network/ovn/ovn_icsb.go](https://github.com/lxc/incus/blob/v6.22.0/internal/server/network/ovn/ovn_icsb.go) (`x_refsource_MISC`)
- [https://github.com/lxc/incus/blob/v6.22.0/internal/server/network/ovn/ovn_nb.go](https://github.com/lxc/incus/blob/v6.22.0/internal/server/network/ovn/ovn_nb.go) (`x_refsource_MISC`)
- [https://github.com/lxc/incus/blob/v6.22.0/internal/server/network/ovn/ovn_sb.go](https://github.com/lxc/incus/blob/v6.22.0/internal/server/network/ovn/ovn_sb.go) (`x_refsource_MISC`)

Affected packages
- `incus` (6.23.0@nixos-25.11, 6.23.0@nixos-unstable)
- `incus-lts` (6.0.6-unstable-2026-03-27@nixos-25.11, 6.0.6-unstable-2026-03-27@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517660
