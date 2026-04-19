From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xrdp: Heap buffer overflow in NeutrinoRDP channel reassembly
Date: Sun, 19 Apr 2026 15:25:15 +0000
Message-ID: <511440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511440
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32623](https://nvd.nist.gov/vuln/detail/CVE-2026-32623)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1171)
- affected package maintainers: cc @chvp, @lucasew

## Description

xrdp is an open source RDP server. Versions through 0.10.5 contain a heap-based buffer overflow vulnerability in the NeutrinoRDP module. When proxying RDP sessions from xrdp to another server, the module fails to properly validate the size of reassembled fragmented virtual channel data against its allocated memory buffer. A malicious downstream RDP server (or an attacker capable of performing a Man-in-the-Middle attack) could exploit this flaw to cause memory corruption, potentially leading to a Denial of Service (DoS) or Remote Code Execution (RCE). The NeutrinoRDP module is not built by default. This vulnerability only affects environments where the module has been explicitly compiled and enabled. Users can verify if the module is built by checking for --enable-neutrinordp in the output of the xrdp -v command. This issue has been fixed in version 0.10.6.

## References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-phw3-qp59-x2v4](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-phw3-qp59-x2v4) (`x_refsource_CONFIRM`)

Affected packages
- `xrdp` (0.10.4.1@nixos-25.11, 0.10.4.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511440
