From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NanoMQ has Heap Buffer Overflow in URI Parameter Parsing
Date: Wed, 22 Apr 2026 14:50:58 +0000
Message-ID: <512405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512405
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32135](https://nvd.nist.gov/vuln/detail/CVE-2026-32135)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1202)
- affected package maintainers: cc @sikmir

## Description

NanoMQ MQTT Broker (NanoMQ) is an all-around Edge Messaging Platform. Versions prior to 0.24.11 have a remotely triggerable heap buffer overflow in the `uri_param_parse` function of NanoMQ's REST API. The vulnerability occurs due to an off-by-one error when allocating memory for query parameter keys and values, allowing an attacker to write a null byte beyond the allocated buffer. This can be triggered via a crafted HTTP request. Version 0.24.11 patches the issue.

## References

- [https://github.com/nanomq/nanomq/security/advisories/GHSA-6w96-9qw7-m599](https://github.com/nanomq/nanomq/security/advisories/GHSA-6w96-9qw7-m599) (`x_refsource_CONFIRM`)
- [https://github.com/nanomq/nanomq/issues/2247](https://github.com/nanomq/nanomq/issues/2247) (`x_refsource_MISC`)
- [https://github.com/nanomq/nanomq/commit/69a97b3b39cc218f044f1c8896f4d3d8757bb394](https://github.com/nanomq/nanomq/commit/69a97b3b39cc218f044f1c8896f4d3d8757bb394) (`x_refsource_MISC`)

Affected packages
- `nanomq` (0.24.10@nixos-25.11, 0.24.11@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512405
