From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zammad has a Server-side request forgery (SSRF) via webhooks
Date: Thu, 09 Apr 2026 07:44:26 +0000
Message-ID: <508226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508226
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34719](https://nvd.nist.gov/vuln/detail/CVE-2026-34719)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1024)
- affected package maintainers: cc @NetaliDev, @Radvendii

## Description

Zammad is a web based open source helpdesk/customer support system. Prior to 7.0.1 and 6.5.4, the webhook model was missing a proper validation for loop back addresses, or link-local addresses — only the URL scheme (HTTP/HTTPS) as well as the hostname was checked. This could end up in retrieving confidential metadata of cloud/hosting providers. The existing check is now extended and is applied when configuring webhooks as well as triggering webhook jobs. This vulnerability is fixed in 7.0.1 and 6.5.4.

## References

- [https://github.com/zammad/zammad/security/advisories/GHSA-2vgc-vfh2-rw75](https://github.com/zammad/zammad/security/advisories/GHSA-2vgc-vfh2-rw75) (`x_refsource_CONFIRM`)

Affected packages
- `zammad` (6.5.2@nixos-25.11, 7.0.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508226
