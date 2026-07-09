From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: etcd: gRPC client listener does not enforce `--client-crl-file` certificate revocation
Date: Thu, 09 Jul 2026 09:18:48 +0000
Message-ID: <539902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539902
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2125)

## [CVE-2026-59818](https://nvd.nist.gov/vuln/detail/CVE-2026-59818)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**etcd: gRPC client listener does not enforce `--client-crl-file` certificate revocation**
etcd is a distributed key-value store for the data of a distributed system. Prior to 3.5.32 and 3.6.13, when etcd is configured with --listen-client-http-urls to split HTTP and gRPC client endpoints onto separate listeners, the --client-crl-file Certificate Revocation List is not enforced on the gRPC listener, allowing a client with a revoked certificate to authenticate successfully over gRPC. This issue is fixed in versions 3.5.32 and 3.6.13.

### References

- [https://github.com/etcd-io/etcd/security/advisories/GHSA-3wh4-j44w-pg92](https://github.com/etcd-io/etcd/security/advisories/GHSA-3wh4-j44w-pg92) (`x_refsource_CONFIRM`)
- [https://github.com/etcd-io/etcd/pull/22007](https://github.com/etcd-io/etcd/pull/22007) (`x_refsource_MISC`)
- [https://github.com/etcd-io/etcd/pull/22021](https://github.com/etcd-io/etcd/pull/22021) (`x_refsource_MISC`)
- [https://github.com/etcd-io/etcd/pull/22025](https://github.com/etcd-io/etcd/pull/22025) (`x_refsource_MISC`)
- [https://github.com/etcd-io/etcd/commit/2308ce1578064641d4d67c40f0487309267d1bef](https://github.com/etcd-io/etcd/commit/2308ce1578064641d4d67c40f0487309267d1bef) (`x_refsource_MISC`)
- [https://github.com/etcd-io/etcd/commit/24838af5a53dd0245adced920e42a9bf0e7a267f](https://github.com/etcd-io/etcd/commit/24838af5a53dd0245adced920e42a9bf0e7a267f) (`x_refsource_MISC`)
- [https://github.com/etcd-io/etcd/commit/8221ae82bc25d4d55ca64382207b69be71038cbb](https://github.com/etcd-io/etcd/commit/8221ae82bc25d4d55ca64382207b69be71038cbb) (`x_refsource_MISC`)
- [https://github.com/etcd-io/etcd/releases/tag/v3.5.32](https://github.com/etcd-io/etcd/releases/tag/v3.5.32) (`x_refsource_MISC`)
- [https://github.com/etcd-io/etcd/releases/tag/v3.6.13](https://github.com/etcd-io/etcd/releases/tag/v3.6.13) (`x_refsource_MISC`)

### Affected packages

- `etcd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+etcd+in%3Atitle+-%3E+in%3Atitle))
  - 3.6.12@nixos-26.05
  - 3.6.12@nixos-unstable
- `etcd_3_4` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+etcd_3_4+in%3Atitle+-%3E+in%3Atitle))
  - 3.4.45@nixos-26.05
  - 3.4.45@nixos-unstable
- `etcd_3_5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+etcd_3_5+in%3Atitle+-%3E+in%3Atitle))
  - 3.5.31@nixos-26.05
  - 3.5.31@nixos-unstable
- `etcd_3_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+etcd_3_6+in%3Atitle+-%3E+in%3Atitle))
  - 3.6.12@nixos-26.05
  - 3.6.12@nixos-unstable
Affected package maintainers: cc @dtomvan

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539902
