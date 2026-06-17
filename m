From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pacemaker: pacemaker: denial of service via integer overflow in remote message decompression
Date: Wed, 17 Jun 2026 07:13:45 +0000
Message-ID: <532559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532559
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1937)

## [CVE-2026-10649](https://nvd.nist.gov/vuln/detail/CVE-2026-10649)

**8.6 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:L/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): High (H)

**Pacemaker: pacemaker: denial of service via integer overflow in remote message decompression**
A flaw was found in Pacemaker. An unauthenticated remote attacker can exploit an integer overflow vulnerability in the remote message decompression process. By sending a specially crafted compressed remote message before authentication, an attacker can cause memory corruption, leading to a denial of service (DoS) in the CIB remote listener. This can result in the affected service crashing.

### References

- https://access.redhat.com/security/cve/CVE-2026-10649 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2462817](https://bugzilla.redhat.com/show_bug.cgi?id=2462817) (`x_refsource_REDHAT`, `issue-tracking`)
- https://github.com/clusterLabs/pacemaker/pull/4128
- http://www.openwall.com/lists/oss-security/2026/06/16/6

### Affected packages

- `pacemaker` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pacemaker+in%3Atitle+-%3E+in%3Atitle))
  - 3.0.1@nixos-unstable
Affected package maintainers: cc @ryantm, @astro

### Additional comment
```
Patch: https://github.com/ClusterLabs/pacemaker/commit/3e2c5e204284acc0b3b65f0b964fe6a7f1c43667
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532559
