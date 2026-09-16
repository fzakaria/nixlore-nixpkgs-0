From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kuma-dp connects to control plane without verifying TLS certificate when no CA is configured
Date: Wed, 16 Sep 2026 11:42:21 +0000
Message-ID: <563865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563865
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2606)

## [CVE-2026-52724](https://nvd.nist.gov/vuln/detail/CVE-2026-52724)

**5.8 MEDIUM** | CVSS:4.0/AV:A/AC:H/AT:P/PR:N/UI:N/VC:N/VI:N/VA:N/SC:H/SI:H/SA:H
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): High (H)
- Subsequent System Impact Integrity (SI): High (H)
- Subsequent System Impact Availability (SA): High (H)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): High (H)
- Modified Subsequent System Impact Integrity (MSI): High (H)
- Modified Subsequent System Impact Availability (MSA): High (H)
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

**kuma-dp connects to control plane without verifying TLS certificate when no CA is configured**
Kuma is a modern Envoy-based service mesh that can run on every cloud across both Kubernetes and VMs. Prior to 2.7.26, 2.9.16, 2.11.14, 2.12.11, and 2.13.7, Universal mode kuma-dp connections to an HTTPS control plane disable TLS peer verification when --ca-cert-file is not supplied and KUMA_CONTROL_PLANE_CA_CERT is unset. The dataplane authentication token is sent over the unverified connection, allowing an on-path attacker to intercept the token, impersonate the control plane, inject a forged bootstrap configuration, and take over the proxy. Standard Kubernetes installations created by kumactl install control-plane or the official Helm chart are unaffected because the mutating admission webhook injects KUMA_CONTROL_PLANE_CA_CERT into each sidecar. This issue is fixed in versions 2.7.26, 2.9.16, 2.11.14, 2.12.11, and 2.13.7.

### References

- [https://github.com/kumahq/kuma/security/advisories/GHSA-wvmp-6r4v-j6cv](https://github.com/kumahq/kuma/security/advisories/GHSA-wvmp-6r4v-j6cv) (`x_refsource_CONFIRM`)
- [https://github.com/kumahq/kuma/pull/16777](https://github.com/kumahq/kuma/pull/16777) (`x_refsource_MISC`)
- [https://github.com/kumahq/kuma/commit/2d0fb382924598f8746bc85c896f50384675940f](https://github.com/kumahq/kuma/commit/2d0fb382924598f8746bc85c896f50384675940f) (`x_refsource_MISC`)
- [https://github.com/kumahq/kuma/commit/85716397ffa404234bf365da0967eca0b0fa1870](https://github.com/kumahq/kuma/commit/85716397ffa404234bf365da0967eca0b0fa1870) (`x_refsource_MISC`)
- [https://github.com/kumahq/kuma/commit/a256af4869ae7e0ebbc2a14dc231e04ac8df1ba3](https://github.com/kumahq/kuma/commit/a256af4869ae7e0ebbc2a14dc231e04ac8df1ba3) (`x_refsource_MISC`)
- [https://github.com/kumahq/kuma/commit/bb56ae628753aaec1f7846a514ab4edc35c0b569](https://github.com/kumahq/kuma/commit/bb56ae628753aaec1f7846a514ab4edc35c0b569) (`x_refsource_MISC`)
- [https://github.com/kumahq/kuma/commit/d4ae0c0151596be991897651f20c5cdf32de1980](https://github.com/kumahq/kuma/commit/d4ae0c0151596be991897651f20c5cdf32de1980) (`x_refsource_MISC`)
- [https://github.com/kumahq/kuma/commit/eb81494c2c7a5536e55c19cdde51b02a03b51e11](https://github.com/kumahq/kuma/commit/eb81494c2c7a5536e55c19cdde51b02a03b51e11) (`x_refsource_MISC`)

### Affected packages

- `kuma-dp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kuma-dp+in%3Atitle+-%3E+in%3Atitle))
  - 2.12.3@nixos-26.05
  - 2.12.3@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563865
