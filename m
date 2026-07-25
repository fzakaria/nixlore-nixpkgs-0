From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libsoup: libsoup: heap buffer over-read via integer underflow in soup_filter_input_stream_read_until()
Date: Sat, 25 Jul 2026 16:50:33 +0000
Message-ID: <545680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545680
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2276)

## [CVE-2026-66337](https://nvd.nist.gov/vuln/detail/CVE-2026-66337)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Libsoup: libsoup: heap buffer over-read via integer underflow in soup_filter_input_stream_read_until()**
A flaw was found in libsoup. An unsigned integer underflow in the soup_filter_input_stream_read_until() function causes a heap buffer over-read when parsing multipart HTTP responses. A malicious HTTP server can exploit this by sending a crafted multipart response, potentially causing the client application to crash or disclose sensitive heap memory.

### References

- https://access.redhat.com/security/cve/CVE-2026-66337 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2506949](https://bugzilla.redhat.com/show_bug.cgi?id=2506949) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `libsoup_3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsoup_3+in%3Atitle+-%3E+in%3Atitle))
  - 3.6.6@nixos-26.05
  - 3.6.6@nixos-unstable
Affected package maintainers: cc @7c6f434c, @jtojnar, @bobby285271

### Additional comment
```
https://gitlab.gnome.org/GNOME/libsoup/-/work_items/532
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545680
