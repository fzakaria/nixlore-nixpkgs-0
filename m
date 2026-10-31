From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unbounded port parsing in URI.parse/1 enables CPU exhaustion denial of service in Elixir
Date: Sat, 31 Oct 2026 10:54:05 +0000
Message-ID: <581341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581341
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3264)

## [CVE-2026-109821](https://tracker.security.nixos.org/suggestions/by-id/64030) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-109821))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**Unbounded port parsing in URI.parse/1 enables CPU exhaustion denial of service in Elixir**
Improper Validation of Specified Quantity in Input vulnerability in the Elixir standard library's URI module allows an attacker who supplies a URL to cause a denial of service through CPU exhaustion.

URI.parse/1 converts the port component with String.to_integer/1 in split_authority/1 (lib/elixir/lib/uri.ex) without bounding its length, so a port of up to 1,262,592 decimal digits produces a bignum of that size and a longer one raises SystemLimitError. Rendering the parsed URI back to text (URI.to_string/1, inspect/1, logging, error formatting) converts the bignum with :erlang.integer_to_binary/1, which is quadratic on Erlang/OTP 27, 28 and 29.0: a 400,000-digit port renders in about 2.6 seconds and a 1 MB port in about 18 seconds. Ports above 65535 are also accepted.

This issue affects elixir: from 0.5.0 before 1.18.6, from 1.19.0-rc.0 before 1.19.7, and from 1.20.0-rc.0 before 1.20.5.

### References

- [Unbounded port parsing in URI.parse/1 enables CPU exhaustion denial of service](https://github.com/elixir-lang/elixir/security/advisories/GHSA-327h-97cv-59xg) (`related`, `vendor-advisory`, `exploit`)
- [EEF CNA record for CVE-2026-109821](https://cna.erlef.org/cves/CVE-2026-109821.html) (`related`)
- [OSV record EEF-CVE-2026-109821](https://osv.dev/vulnerability/EEF-CVE-2026-109821) (`related`)
- [Erlang/OTP advisory for the same issue in uri_string](https://github.com/erlang/otp/security/advisories/GHSA-8qw4-2chm-mvj2) (`related`)
- [Introducing commit 3980182 in elixir-lang/elixir](https://github.com/elixir-lang/elixir/commit/39801821eef2d06524e5ebf5a0e4b3c380ad23ae) (`related`)
- [Fix commit 9a39d64 in elixir-lang/elixir](https://github.com/elixir-lang/elixir/commit/9a39d64a4473d02681c486bc70681c972479d32b) (`patch`)
- [Fix commit b70f33a in elixir-lang/elixir](https://github.com/elixir-lang/elixir/commit/b70f33a591b6ab8eb0fa4a7e00bac1c2ed4e0d58) (`patch`)
- [Fix commit 07d9abc in elixir-lang/elixir](https://github.com/elixir-lang/elixir/commit/07d9abc3f3ac4c8d2ba8384bd102b6d6205b08b7) (`patch`)
- [Fix commit d879b39 in elixir-lang/elixir](https://github.com/elixir-lang/elixir/commit/d879b39d778fec2f475689573d5672720c4f2a21) (`patch`)

### Additional comment
```
Needs backport to stable
```
## Affected packages

- `elixir` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+elixir+in%3Atitle+-%3E+in%3Atitle))
  - 1.18.6@master
  - 1.18.5@release-26.05
- `elixir_1_18` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+elixir_1_18+in%3Atitle+-%3E+in%3Atitle))
  - 1.18.6@master
  - 1.18.5@release-26.05
- `elixir_1_19` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+elixir_1_19+in%3Atitle+-%3E+in%3Atitle))
  - 1.19.7@master
  - 1.19.6@release-26.05

## Affected package maintainers

@happysalada, @gleber, @ankhers, @yurrriq, @DianaOlympos, @adamcstephens

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581341
