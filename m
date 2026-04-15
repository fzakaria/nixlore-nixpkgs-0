From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jellyfin: Potential SSRF + Arbitrary file read via LiveTV M3U tuner
Date: Wed, 15 Apr 2026 06:35:41 +0000
Message-ID: <510191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510191
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35032](https://nvd.nist.gov/vuln/detail/CVE-2026-35032)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1110)

## Description

Jellyfin is an open source self hosted media server. Versions prior to 10.11.7 contain a vulnerability chain in the LiveTV M3U tuner endpoint (POST /LiveTv/TunerHosts), where the tuner URL is not validated, allowing local file read via non-HTTP paths and Server-Side Request Forgery (SSRF) via HTTP URLs. This is exploitable by any authenticated user because the EnableLiveTvManagement permission defaults to true for all new users. An attacker can chain these vulnerabilities by adding an M3U tuner pointing to an attacker-controlled server, serving a crafted M3U with a channel pointing to the Jellyfin database, exfiltrating the database to extract admin session tokens, and escalating to admin privileges. This issue has been fixed in version 10.11.7. If users are unable to upgrade immediately, they can disable Live TV Management privileges for all users.

## References

- [https://github.com/jellyfin/jellyfin/security/advisories/GHSA-8fw7-f233-ffr8](https://github.com/jellyfin/jellyfin/security/advisories/GHSA-8fw7-f233-ffr8) (`x_refsource_CONFIRM`)

Affected packages
- `jellyfin` (10.11.8@nixos-25.11, 10.11.8@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510191
