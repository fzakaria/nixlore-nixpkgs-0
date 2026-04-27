From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deskflow: clipboard deserialization global-buffer-overflow
Date: Mon, 27 Apr 2026 08:36:19 +0000
Message-ID: <513910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513910
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41476](https://nvd.nist.gov/vuln/detail/CVE-2026-41476)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1257)
- affected package maintainers: cc @flacks

## Description

Deskflow is a keyboard and mouse sharing app.  Prior to 1.26.0.138, a remote memory-safety vulnerability in Deskflow's clipboard deserialization allows a connected peer to trigger an out-of-bounds read by sending a malformed clipboard update. The issue is in the implementation of src/lib/deskflow/IClipboard.cpp. This is reachable because ClipboardChunk::assemble() in src/lib/deskflow/ClipboardChunk.cpp validates only the outer clipboard transfer size. It does not validate the internal structure of the serialized clipboard blob, so malformed inner lengths reach IClipboard::unmarshall() unchanged. This vulnerability is fixed in 1.26.0.138.

## References

- [https://github.com/deskflow/deskflow/security/advisories/GHSA-3jp5-g964-cgmh](https://github.com/deskflow/deskflow/security/advisories/GHSA-3jp5-g964-cgmh) (`x_refsource_CONFIRM`)

Affected packages
- `deskflow` (1.24.0@nixos-25.11, 1.25.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513910
