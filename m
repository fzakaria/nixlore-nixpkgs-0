From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libarchive: double-free vulnerability in rar5 decompression logic via dangling filtered_buf pointer in init_unpack()
Date: Wed, 01 Jul 2026 10:27:50 +0000
Message-ID: <537359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537359
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2042)

## [CVE-2026-14164](https://nvd.nist.gov/vuln/detail/CVE-2026-14164)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Libarchive: double-free vulnerability in rar5 decompression logic via dangling filtered_buf pointer in init_unpack()**
A double free issue has been identified in libarchive's RAR5 reader. During parsing of a specially crafted RAR5 archive, the filtered_buf pointer may remain stale after being freed during unpacking state reinitialization. Subsequent processing of another archive entry can trigger a second free of the same memory region, resulting in a double-free condition. Successful exploitation may cause applications using the vulnerable libarchive API to terminate unexpectedly, leading to a denial of service.

### References

- [RHSA-2026:30333](https://access.redhat.com/errata/RHSA-2026:30333) (`vendor-advisory`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-14164 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2493411](https://bugzilla.redhat.com/show_bug.cgi?id=2493411) (`issue-tracking`, `x_refsource_REDHAT`)
- https://github.com/libarchive/libarchive/issues/3069 (`exploit`)
- https://github.com/libarchive/libarchive/pull/3071

### Affected packages

- `libarchive` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libarchive+in%3Atitle+-%3E+in%3Atitle))
  - 3.8.7@nixos-26.05
  - 3.8.7@nixos-unstable
Affected package maintainers: cc @jcumming

### Additional comment
```
Patch: https://github.com/libarchive/libarchive/commit/42453cf16255800726b4efedab25138639ceef20
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537359
