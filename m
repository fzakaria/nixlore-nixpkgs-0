From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Glances IP Plugin has SSRF via public_api that leads to credential leakage
Date: Wed, 22 Apr 2026 14:50:52 +0000
Message-ID: <512402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512402
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35587](https://nvd.nist.gov/vuln/detail/CVE-2026-35587)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1199)
- affected package maintainers: cc @k0ral, @MiniHarinn

## Description

Glances is an open-source system cross-platform monitoring tool. Prior to version 4.5.4, a Server-Side Request Forgery (SSRF) vulnerability exists in the Glances IP plugin due to improper validation of the public_api configuration parameter. The value of public_api is used directly in outbound HTTP requests without any scheme restriction or hostname/IP validation. An attacker who can modify the Glances configuration can force the application to send requests to arbitrary internal or external endpoints. Additionally, when public_username and public_password are set, Glances automatically includes these credentials in the Authorization: Basic header, resulting in credential leakage to attacker-controlled servers. This vulnerability can be exploited to access internal network services, retrieve sensitive data from cloud metadata endpoints, and/or exfiltrate credentials via outbound HTTP requests. The issue arises because public_api is passed directly to the HTTP client (urlopen_auth) without validation, allowing unrestricted outbound connections and unintended disclosure of sensitive information. Version 4.5.4 contains a patch.

## References

- [https://github.com/nicolargo/glances/security/advisories/GHSA-g5pq-48mj-jvw8](https://github.com/nicolargo/glances/security/advisories/GHSA-g5pq-48mj-jvw8) (`x_refsource_CONFIRM`)
- [https://github.com/nicolargo/glances/commit/d6808be66728956477cc4b544bab1acd71ac65fb](https://github.com/nicolargo/glances/commit/d6808be66728956477cc4b544bab1acd71ac65fb) (`x_refsource_MISC`)

Affected packages
- `glances` (4.3.3@nixos-25.11, 4.5.3.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512402
