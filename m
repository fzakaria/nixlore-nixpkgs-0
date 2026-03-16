From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GStreamer rtpqdm2depay Out-Of-Bounds Write Remote Code Execution Vulnerability
Date: Mon, 16 Mar 2026 10:07:33 +0000
Message-ID: <500354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500354
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-3083](https://nvd.nist.gov/vuln/detail/CVE-2026-3083)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0663)
- affected package maintainers: cc @ttuegel, @matthewbauer

## Description

GStreamer rtpqdm2depay Out-Of-Bounds Write Remote Code Execution Vulnerability. This vulnerability allows remote attackers to execute arbitrary code on affected installations of GStreamer. Interaction with this library is required to exploit this vulnerability but attack vectors may vary depending on the implementation.

The specific flaw exists within the processing of X-QDM RTP payload elements. When parsing the packetid element, the process does not properly validate user-supplied data, which can result in a write past the end of an allocated array. An attacker can leverage this vulnerability to execute code in the context of the current process. Was ZDI-CAN-28850.

Affected packages
- `gst_all_1.gstreamer` (1.26.5@nixos-25.11, 1.26.5@nixos-unstable)

## Additional comment
```
OSS Sec announcement: https://www.openwall.com/lists/oss-security/2026/03/16/2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500354
