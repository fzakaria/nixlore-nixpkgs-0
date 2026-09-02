From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: svgo: security issues < 4.1.0
Date: Wed, 02 Sep 2026 09:48:39 +0000
Message-ID: <559067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559067
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2470)

## [CVE-2026-73650](https://nvd.nist.gov/vuln/detail/CVE-2026-73650)

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**SVGO: removeScripts plugin leaves some executable scripts intact**
SVGO, short for SVG Optimizer, is a Node.js library and command-line application for optimizing SVG files. From version 1.0.0 until versions 2.8.3, 3.3.4, and 4.0.2, the removeScripts plugin, named removeScriptElement in versions 1 through 3, can leave executable content in optimized SVGs because it does not remove namespaced or prefixed script elements such as <svg:script> and, in versions 3 and 4, matches JavaScript URIs case sensitively. Applications that process untrusted SVG input with this plugin enabled and serve the result can allow scripts to execute when another user opens the SVG, exposing local storage or cookies. This issue is fixed in versions 2.8.3, 3.3.4, and 4.0.2.

### References

- [https://github.com/svg/svgo/security/advisories/GHSA-2p49-hgcm-8545](https://github.com/svg/svgo/security/advisories/GHSA-2p49-hgcm-8545) (`x_refsource_CONFIRM`)
- [https://github.com/svg/svgo/commit/628e3bc7336625a30365d0a9b60185307d852466](https://github.com/svg/svgo/commit/628e3bc7336625a30365d0a9b60185307d852466) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/commit/72a23886b4698b27624b936f3a15a80afd36d75f](https://github.com/svg/svgo/commit/72a23886b4698b27624b936f3a15a80afd36d75f) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/commit/f529cfccc6c154d6f6eabe276ec637a8c5db6763](https://github.com/svg/svgo/commit/f529cfccc6c154d6f6eabe276ec637a8c5db6763) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/releases/tag/v2.8.3](https://github.com/svg/svgo/releases/tag/v2.8.3) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/releases/tag/v3.3.4](https://github.com/svg/svgo/releases/tag/v3.3.4) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/releases/tag/v4.0.2](https://github.com/svg/svgo/releases/tag/v4.0.2) (`x_refsource_MISC`)

### Affected packages

- `svgo` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+svgo+in%3Atitle+-%3E+in%3Atitle))
  - 4.0.1@nixos-26.05
  - 4.0.1@nixos-unstable

## [CVE-2026-84369](https://nvd.nist.gov/vuln/detail/CVE-2026-84369)

**6.1 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**SVGO: removeScripts incompletely sanitizes executable HTML in SVG foreignObject elements**
SVGO, short for SVG Optimizer, is a Node.js library and command-line application for optimizing SVG files. From version 1.0.0 until versions 2.8.4, 3.3.5, and 4.1.0, the opt-in removeScripts plugin, named removeScriptElement in versions 2 and 3 and implemented in plugins/removeScripts.js, removes SVG and XHTML script elements but does not inspect executable HTML content inside SVG foreignObject elements. Event-handler attributes such as onload and onbeforetoggle, srcdoc documents, and executable URLs in the action, data, formaction, href, and src attributes can remain in attacker-controlled SVG input. When an application uses the plugin as its only protection and serves the optimized SVG in an active browser context, the payload can execute script in the viewer's origin, expose data, modify content, or perform actions as the victim. This issue is fixed in versions 2.8.4, 3.3.5, and 4.1.0.

### References

- [https://github.com/svg/svgo/security/advisories/GHSA-4vpr-x523-8j87](https://github.com/svg/svgo/security/advisories/GHSA-4vpr-x523-8j87) (`x_refsource_CONFIRM`)
- [https://github.com/svg/svgo/pull/2264](https://github.com/svg/svgo/pull/2264) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/pull/2269](https://github.com/svg/svgo/pull/2269) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/pull/2272](https://github.com/svg/svgo/pull/2272) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/commit/0557385564a5c6c11d76cd934a6cff94451e532c](https://github.com/svg/svgo/commit/0557385564a5c6c11d76cd934a6cff94451e532c) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/commit/994a9f00d79ddec68ce19a1ce9eb8ca08d747e4f](https://github.com/svg/svgo/commit/994a9f00d79ddec68ce19a1ce9eb8ca08d747e4f) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/commit/fd51e474a300417d9361d9302d596b1763146327](https://github.com/svg/svgo/commit/fd51e474a300417d9361d9302d596b1763146327) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/releases/tag/v2.8.4](https://github.com/svg/svgo/releases/tag/v2.8.4) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/releases/tag/v3.3.5](https://github.com/svg/svgo/releases/tag/v3.3.5) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/releases/tag/v4.1.0](https://github.com/svg/svgo/releases/tag/v4.1.0) (`x_refsource_MISC`)

### Affected packages

- `svgo` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+svgo+in%3Atitle+-%3E+in%3Atitle))
  - 4.0.1@nixos-26.05
  - 4.0.1@nixos-unstable

## [CVE-2026-84370](https://nvd.nist.gov/vuln/detail/CVE-2026-84370)

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**SVGO: removeScripts allows executable links through namespace and control-character bypasses**
SVGO, short for SVG Optimizer, is a Node.js library and command-line application for optimizing SVG files. From version 1.0.0 until versions 2.8.4, 3.3.5, and 4.1.0, the opt-in removeScripts plugin, named removeScriptElement in versions 2 and 3, incompletely filters executable links in plugins/removeScripts.js and lib/svgo/tools.js. The plugin does not recognize namespace-prefixed SVG anchor elements such as svg:a with href or namespaced *:href values, and it does not remove ASCII tab, line-feed, or carriage-return characters before checking URL schemes. Browsers remove those characters before parsing a scheme, allowing an executable link to pass the plugin's check. When an application processes attacker-controlled SVG input and serves the result in an active browser context, a victim who activates the surviving link can execute script in the SVG's origin, expose data, modify content, or perform actions as the victim. This issue is fixed in versions 2.8.4, 3.3.5, and 4.1.0.

### References

- [https://github.com/svg/svgo/security/advisories/GHSA-w27v-7q3p-w38r](https://github.com/svg/svgo/security/advisories/GHSA-w27v-7q3p-w38r) (`x_refsource_CONFIRM`)
- [https://github.com/svg/svgo/pull/2268](https://github.com/svg/svgo/pull/2268) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/pull/2269](https://github.com/svg/svgo/pull/2269) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/pull/2272](https://github.com/svg/svgo/pull/2272) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/commit/0557385564a5c6c11d76cd934a6cff94451e532c](https://github.com/svg/svgo/commit/0557385564a5c6c11d76cd934a6cff94451e532c) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/commit/3db3ef33e409a0bc0fdaf255e46c908b00e93bc2](https://github.com/svg/svgo/commit/3db3ef33e409a0bc0fdaf255e46c908b00e93bc2) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/commit/994a9f00d79ddec68ce19a1ce9eb8ca08d747e4f](https://github.com/svg/svgo/commit/994a9f00d79ddec68ce19a1ce9eb8ca08d747e4f) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/releases/tag/v2.8.4](https://github.com/svg/svgo/releases/tag/v2.8.4) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/releases/tag/v3.3.5](https://github.com/svg/svgo/releases/tag/v3.3.5) (`x_refsource_MISC`)
- [https://github.com/svg/svgo/releases/tag/v4.1.0](https://github.com/svg/svgo/releases/tag/v4.1.0) (`x_refsource_MISC`)

### Affected packages

- `svgo` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+svgo+in%3Atitle+-%3E+in%3Atitle))
  - 4.0.1@nixos-26.05
  - 4.0.1@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559067
