From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tetragon: Unauthenticated Tetragon gRPC admin API accessible from hostNetwork pods
Date: Sat, 07 Nov 2026 12:00:19 +0000
Message-ID: <584440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584440
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3398)

## [CVE-2026-65960](https://tracker.security.nixos.org/suggestions/by-id/67532) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-65960))

**8.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Tetragon: Unauthenticated Tetragon gRPC admin API accessible from hostNetwork pods**
Tetragon is an eBPF-based security observability and runtime enforcement project. Versions before 1.7.0 can use a Helm default that exposes the privileged Tetragon gRPC API through an unauthenticated TCP listener on localhost:54321. An attacker who can run or compromise same-node hostNetwork pods can reach the listener and invoke privileged methods without authentication. These methods can add, delete, or reconfigure tracing policies and change debug settings, potentially resulting in privilege escalation or container escape. Version 1.7.0 changes the default endpoint to a Unix-domain socket. Deployments that do not expose an unauthenticated TCP listener are not affected.

### References

- [https://github.com/cilium/tetragon/security/advisories/GHSA-6qqg-3qf7-p3v5](https://github.com/cilium/tetragon/security/advisories/GHSA-6qqg-3qf7-p3v5) (`x_refsource_CONFIRM`)
- [https://github.com/cilium/tetragon/pull/4882](https://github.com/cilium/tetragon/pull/4882) (`x_refsource_MISC`)
- [https://github.com/cilium/tetragon/commit/8e89933d3526f37c04f7523013ff32f8b1c6f62a](https://github.com/cilium/tetragon/commit/8e89933d3526f37c04f7523013ff32f8b1c6f62a) (`x_refsource_MISC`)
- [https://github.com/cilium/tetragon/commit/fe46101770b960ebbf39fe9749bb20d49cf178b2](https://github.com/cilium/tetragon/commit/fe46101770b960ebbf39fe9749bb20d49cf178b2) (`x_refsource_MISC`)
- [https://github.com/cilium/tetragon/releases/tag/v1.7.0](https://github.com/cilium/tetragon/releases/tag/v1.7.0) (`x_refsource_MISC`)

## Affected packages

- `tetragon` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tetragon+in%3Atitle))
  - 1.7.1@master
  - 1.6.0@release-26.05

## Affected package maintainers

@gngram, @RoGreat

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584440
