From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Navidrome affected by Denial of Service and disk exhaustion via oversized `size` parameter in `/rest/getCoverArt` and `/share/img/<token>` endpoints
Date: Thu, 05 Feb 2026 15:07:13 +0000
Message-ID: <487268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487268
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25579](https://nvd.nist.gov/vuln/detail/CVE-2026-25579)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0096)
- affected package maintainers: cc @squalus, @tebriel, @aciceri

## Description

Navidrome is an open source web-based music collection server and streamer. Prior to version 0.60.0, authenticated users can crash the Navidrome server by supplying an excessively large size parameter to /rest/getCoverArt or to a shared-image URL (/share/img/<token>). When processing such requests, the server attempts to create an extremely large resized image, causing uncontrolled memory growth. This triggers the Linux OOM killer, terminates the Navidrome process, and results in a full service outage. If the system has sufficient memory and survives the allocation, Navidrome then writes these extremely large resized images into its cache directory, allowing an attacker to rapidly exhaust server disk space as well. This issue has been patched in version 0.60.0.

Affected packages
- `navidrome` (0.59.0@nixos-25.11, 0.59.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/navidrome/navidrome/security/advisories/GHSA-hrr4-3wgr-68x3
Release notes: https://github.com/navidrome/navidrome/releases/tag/v0.60.0 (section Security)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487268
