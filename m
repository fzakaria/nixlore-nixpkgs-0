From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gst-plugins-good: assertion failures in FLV demuxer when parsing malformed enhanced audio/video tags
Date: Wed, 04 Nov 2026 08:16:58 +0000
Message-ID: <583068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583068
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3320)

## [CVE-2026-119843](https://tracker.security.nixos.org/suggestions/by-id/65416) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119843))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Gst-plugins-good: assertion failures in FLV demuxer when parsing malformed enhanced audio/video tags**
A flaw was found in GStreamer's gst-plugins-good package. The FLV media demuxer does not properly validate buffer sizes and data availability when processing enhanced audio and video tags in malformed or truncated FLV streams. A remote attacker could exploit this vulnerability by providing a specially crafted FLV media file that, when opened or streamed by a GStreamer-based application, triggers an assertion failure or a process crash, leading to denial of service.

### References

- https://access.redhat.com/security/cve/CVE-2026-119843 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2564182](https://bugzilla.redhat.com/show_bug.cgi?id=2564182) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/11244.patch
- https://gstreamer.freedesktop.org/security/sa-2026-0020.html

### Additional comment
```
Needs something on stable
```
## Affected packages

- `gst_all_1.gst-plugins-good` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gst_all_1.gst-plugins-good+in%3Atitle+-%3E+in%3Atitle))
  - 1.28.7@master
  - 1.26.11@release-26.05

## Affected package maintainers

@hesiod

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583068
