From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Template::Plugin::HTML versions through 3.102 for Perl allows HTML and JavaScript to be injected
Date: Mon, 20 Jul 2026 08:28:49 +0000
Message-ID: <543761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543761
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2171)

## [CVE-2026-5090](https://nvd.nist.gov/vuln/detail/CVE-2026-5090)

**Template::Plugin::HTML versions through 3.102 for Perl allows HTML and JavaScript to be injected**
Template::Plugin::HTML versions through 3.102 for Perl allows HTML and JavaScript to be injected.

The html_filter function did not escape single quotes. HTML attributes inside of single quotes could be have code injected.  For example, the variable "var" in

    <a id='ref' title='[% var | html %]'>

would not be properly escaped. An attacker could insert some limited HTML and JavaScript, for example,

    var = " ' onclick='while (true) { alert(1) }'"

Note that arbitrary HTML and JavaScript would be difficult to inject, because angle brackets, ampersands and double-quotes would still be escaped.

### References

- https://github.com/abw/Template2/issues/327 (`issue-tracking`)
- https://github.com/abw/Template2/pull/337/changes/11c78a7a771d4af505efeb754a0b8775689c2eae (`patch`)
- http://www.openwall.com/lists/oss-security/2026/05/19/40

### Affected packages

- `perlPackages.TemplateToolkit` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perlPackages.TemplateToolkit+in%3Atitle+-%3E+in%3Atitle))
  - 3.101@nixos-unstable
- `perl5Packages.TemplateToolkit` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl5Packages.TemplateToolkit+in%3Atitle+-%3E+in%3Atitle))
  - 3.101@nixos-unstable
- `perl538Packages.TemplateToolkit` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl538Packages.TemplateToolkit+in%3Atitle+-%3E+in%3Atitle))
- `perl540Packages.TemplateToolkit` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+perl540Packages.TemplateToolkit+in%3Atitle+-%3E+in%3Atitle))

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543761
