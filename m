From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libslirp: libslirp: queue pointer corruption in if_output() leading to denial of service
Date: Wed, 04 Nov 2026 08:18:57 +0000
Message-ID: <583082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583082
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3334)

## [CVE-2026-120831](https://tracker.security.nixos.org/suggestions/by-id/65869) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-120831))

**6.5 MEDIUM** | CVSS:3.1/AV:A/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Libslirp: libslirp: queue pointer corruption in if_output() leading to denial of service**
A flaw was found in libslirp in if_output(). When moving a session from the fast queue to the batch queue, the code unlinked and reinserted an arbitrary packet via ifm->m_nextpkt instead of the session queue head, corrupting queue pointers. A guest generating burst traffic could crash the host networking process, causing a denial of service.

### References

- https://access.redhat.com/security/cve/CVE-2026-120831 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2565425](https://bugzilla.redhat.com/show_bug.cgi?id=2565425) (`x_refsource_REDHAT`, `issue-tracking`)
- https://gitlab.freedesktop.org/slirp/libslirp/-/commit/bad35bd3b529dc47aa109980a69a36da7848ab76

## Affected packages

- `libslirp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libslirp+in%3Atitle+-%3E+in%3Atitle))
  - 4.9.5@master
  - 4.9.3@release-26.05

## Affected package maintainers

@jtojnar, @hesiod, @Hythera

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583082
