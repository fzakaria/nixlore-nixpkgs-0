From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Epiphany: address bar / host spoofing via userinfo in ephy_uri_get_decoded_host()
Date: Fri, 07 Aug 2026 15:12:24 +0000
Message-ID: <550211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550211
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2368)

## [CVE-2026-18487](https://nvd.nist.gov/vuln/detail/CVE-2026-18487)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Epiphany: address bar / host spoofing via userinfo in ephy_uri_get_decoded_host()**
A flaw was found in Epiphany. An issue in how the browser reads web addresses allows attackers to fake the domain name shown in the address bar. If a user clicks a specially crafted link containing a colon (for example, [https://trusted.com:80@attacker.com/](https://trusted.com:80@attacker.com/)), the address bar and security menus will display the safe website (trusted.com) but it will actually load the attacker website (attacker.com) on the screen. This allows attackers to create convincing phishing pages to trick users into trusting a malicious site.

### References

- https://access.redhat.com/security/cve/CVE-2026-18487 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2509570](https://bugzilla.redhat.com/show_bug.cgi?id=2509570) (`x_refsource_REDHAT`, `issue-tracking`)
- https://gitlab.gnome.org/GNOME/epiphany/-/commit/0dde1d369458ac5c44b74b5ad3c433f825f6f8af
- https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2897

### Affected packages

- `epiphany` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+epiphany+in%3Atitle+-%3E+in%3Atitle))
  - 50.4@nixos-26.05
  - 50.4@nixos-unstable
- `pantheon.epiphany` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pantheon.epiphany+in%3Atitle+-%3E+in%3Atitle))
  - 50.4@nixos-26.05
  - 50.4@nixos-unstable
Affected package maintainers: cc @bobby285271, @thunze, @nekowinston, @jtojnar, @theCapypara, @davidak

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550211
