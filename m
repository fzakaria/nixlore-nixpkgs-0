From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lemmy: Unauthenticated SSRF via file_type query parameter injection in image endpoint
Date: Sat, 07 Mar 2026 14:09:00 +0000
Message-ID: <497576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497576
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-29178](https://nvd.nist.gov/vuln/detail/CVE-2026-29178)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0533)
- affected package maintainers: cc @happysalada, @georgyo, @billewanick

## Description

Lemmy, a link aggregator and forum for the fediverse, is vulnerable to server-side request forgery via a dependency on activitypub_federation, a framework for ActivityPub federation in Rust. Prior to version 0.19.16, the GET /api/v4/image/{filename} endpoint is vulnerable to unauthenticated SSRF through parameter injection in the file_type query parameter. An attacker can inject arbitrary query parameters into the internal request to pict-rs, including the proxy parameter which causes pict-rs to fetch arbitrary URLs. This issue has been patched in version 0.19.16.

Affected packages
- `lemmy-server` (0.19.13@nixos-25.11, 0.19.15@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497576
