From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vite: Remote code execution using `__vite-browser-external` virtual module
Date: Tue, 01 Dec 2026 20:53:33 +0000
Message-ID: <596266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596266
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3749)

## [CVE-2026-140097](https://tracker.security.nixos.org/suggestions/by-id/81352) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-140097))

**9.1 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Vite: Remote code execution using `__vite-browser-external` virtual module**
Vite is a frontend tooling framework for JavaScript. From 4.0.0 until 6.4.6, 7.3.8, 8.1.7, 8.2.5, and 8.3.7 in Vite, and prior to 1.5.1 in vite-plus, a network-exposed development server embeds request-derived module identifiers from the __vite-browser-external:<suffix> and __vite-optional-peer-dep:<suffix> virtual modules into trusted generated JavaScript without escaping. A remote unauthenticated attacker can inject an import that adds an outside file to the server.fs module allow list and can reach server-side evaluation through new Worker or import.meta.glob processing, allowing disclosure of local files and arbitrary code execution in the development-server process. This issue is fixed in Vite 6.4.6, 7.3.8, 8.1.7, 8.2.5, and 8.3.7, and in vite-plus 1.5.1.

### References

- [https://github.com/vitejs/vite/pull/24043](https://github.com/vitejs/vite/pull/24043) (`x_refsource_MISC`)
- [https://github.com/vitejs/vite/pull/24044](https://github.com/vitejs/vite/pull/24044) (`x_refsource_MISC`)
- [https://github.com/vitejs/vite/releases/tag/v6.4.6](https://github.com/vitejs/vite/releases/tag/v6.4.6) (`x_refsource_MISC`)
- [https://github.com/vitejs/vite/releases/tag/v7.3.8](https://github.com/vitejs/vite/releases/tag/v7.3.8) (`x_refsource_MISC`)
- [https://github.com/vitejs/vite/releases/tag/v8.1.7](https://github.com/vitejs/vite/releases/tag/v8.1.7) (`x_refsource_MISC`)
- [https://github.com/vitejs/vite/releases/tag/v8.2.5](https://github.com/vitejs/vite/releases/tag/v8.2.5) (`x_refsource_MISC`)
- [https://github.com/vitejs/vite/releases/tag/v8.3.7](https://github.com/vitejs/vite/releases/tag/v8.3.7) (`x_refsource_MISC`)
- [https://github.com/vitejs/vite/blob/v6.4.6/packages/vite/CHANGELOG.md](https://github.com/vitejs/vite/blob/v6.4.6/packages/vite/CHANGELOG.md) (`x_refsource_MISC`)
- [https://github.com/vitejs/vite/blob/v7.3.8/packages/vite/CHANGELOG.md](https://github.com/vitejs/vite/blob/v7.3.8/packages/vite/CHANGELOG.md) (`x_refsource_MISC`)
- [https://github.com/vitejs/vite/blob/v8.1.7/packages/vite/CHANGELOG.md](https://github.com/vitejs/vite/blob/v8.1.7/packages/vite/CHANGELOG.md) (`x_refsource_MISC`)
- [https://github.com/vitejs/vite/blob/v8.2.5/packages/vite/CHANGELOG.md](https://github.com/vitejs/vite/blob/v8.2.5/packages/vite/CHANGELOG.md) (`x_refsource_MISC`)
- [https://github.com/vitejs/vite/security/advisories/GHSA-p4f5-76q4-ffq7](https://github.com/vitejs/vite/security/advisories/GHSA-p4f5-76q4-ffq7) (`x_refsource_CONFIRM`)
- [https://github.com/vitejs/vite/commit/4b4291018a34d1591a6a18ab5c406d5b6a7a4ea1](https://github.com/vitejs/vite/commit/4b4291018a34d1591a6a18ab5c406d5b6a7a4ea1) (`x_refsource_MISC`)
- [https://github.com/vitejs/vite/commit/517affb174632db347a6a2426f12eab020277946](https://github.com/vitejs/vite/commit/517affb174632db347a6a2426f12eab020277946) (`x_refsource_MISC`)
- [https://github.com/vitejs/vite/commit/8ef8a1b27bcd0e8e7693569f98b52b1b111025ca](https://github.com/vitejs/vite/commit/8ef8a1b27bcd0e8e7693569f98b52b1b111025ca) (`x_refsource_MISC`)
- [https://github.com/vitejs/vite/commit/e5f23b60f0c46a906a60986faad88a5bd7611a15](https://github.com/vitejs/vite/commit/e5f23b60f0c46a906a60986faad88a5bd7611a15) (`x_refsource_MISC`)

## Affected packages

- `vitejs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vitejs+in%3Atitle))
  - 7.3.1@master
  - 7.3.1@release-26.05
  - 7.3.1@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596266
