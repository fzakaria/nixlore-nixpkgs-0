From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Insecure deserializaiton in the httpx Ruby gem via unsafe Oj object-mode
Date: Wed, 18 Nov 2026 22:25:04 +0000
Message-ID: <590121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590121
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3505)

## [CVE-2026-129784](https://tracker.security.nixos.org/suggestions/by-id/73141) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-129784))

**8.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Insecure deserializaiton in the httpx Ruby gem via unsafe Oj object-mode**
The httpx Ruby gem parses JSON response bodies through its transcoder layer. HTTPX::Response#json delegates to Transcoder::JSON.decode, and when the oj gem is loaded and multi_json is absent, the decoder falls back to json_load, which calls Oj.load(response.to_s) with no mode option. Oj.load defaults to :object mode, in which a response document can allocate any already-loaded Ruby class ("^o":"ClassName") and set its instance variables, or resolve a class or module reference ("^c":"Name"). An attacker who controls, or can influence, the URL an application fetches with HTTPX.get(url).json therefore controls object instantiation in the victim process. With a matching gadget chain, this issue can potentially cause remote code execution. Affects httpx 1.9.0; fixed in 1.9.1.

### References

- [httpx repository](https://github.com/HoneyryderChuck/httpx) (`product`)
- [httpx on RubyGems](https://rubygems.org/gems/httpx) (`product`)
- [Fix commit: json: fix oj integration to avoid RCE mode](https://github.com/HoneyryderChuck/httpx/commit/eeb785d3250eee9379494fb62c37c315a31e327c) (`patch`)
- [httpx v1.9.1 (fixed version)](https://github.com/HoneyryderChuck/httpx/releases/tag/v1.9.1) (`patch`)
- [Oj security documentation: :object mode and safe loading](https://github.com/ohler55/oj/blob/develop/pages/Security.md) (`technical-description`)
- https://gitlab.com/os85/httpx (`product`)
- https://gitlab.com/os85/httpx/-/commit/eeb785d3250eee9379494fb62c37c315a31e327c (`patch`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `httpx` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+httpx+in%3Atitle))
  - 1.12.0@master
  - 1.9.0@release-26.05

## Affected package maintainers

@fabaff

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590121
