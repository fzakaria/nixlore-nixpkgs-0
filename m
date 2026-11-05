From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telepresence2: security issues < 2.31.0
Date: Thu, 05 Nov 2026 18:34:35 +0000
Message-ID: <583716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583716
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3342)

## [CVE-2026-102339](https://tracker.security.nixos.org/suggestions/by-id/66300) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102339))

**8.2 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Telepresence: Tunnel endpoint accepts caller-supplied session ID with no ownership proof — active client sessions hijackable**
Telepresence enables local development against a remote Kubernetes or OpenShift cluster. Prior to 2.31.0, the Traffic Manager Tunnel gRPC streaming endpoint parses a session ID from the first bytes of a caller-controlled message in pkg/tunnel/message.go and passes it to state.Tunnel without verifying that the caller owns the active session. An attacker who obtains a valid active session ID through log leakage, cluster-internal channels, or the unauthenticated ArriveAsClient endpoint can attach a routed tunnel to that session and gain its network routing capabilities. UUID4 session IDs make cold brute force impractical. This vulnerability is fixed in 2.31.0.

### References

- [https://github.com/telepresenceio/telepresence/security/advisories/GHSA-6j3h-rp73-6rvf](https://github.com/telepresenceio/telepresence/security/advisories/GHSA-6j3h-rp73-6rvf) (`x_refsource_CONFIRM`)
- [https://github.com/telepresenceio/telepresence/pull/4217](https://github.com/telepresenceio/telepresence/pull/4217) (`x_refsource_MISC`)
- [https://github.com/telepresenceio/telepresence/commit/1312482488b771742dbedd3015f9a81a27532de6](https://github.com/telepresenceio/telepresence/commit/1312482488b771742dbedd3015f9a81a27532de6) (`x_refsource_MISC`)
- [https://github.com/telepresenceio/telepresence/commit/36458b65a010d2b316af48cd90e193ba190785d9](https://github.com/telepresenceio/telepresence/commit/36458b65a010d2b316af48cd90e193ba190785d9) (`x_refsource_MISC`)
- [https://github.com/telepresenceio/telepresence/releases/tag/v2.31.0](https://github.com/telepresenceio/telepresence/releases/tag/v2.31.0) (`x_refsource_MISC`)

### Additional comment
```
Needs a backport
```
## [CVE-2026-102340](https://tracker.security.nixos.org/suggestions/by-id/66078) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102340))

**8.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Telepresence: Traffic Manager gRPC has no auth — any pod claims arbitrary namespace and intercepts services, receiving victim environment secrets**
Telepresence enables local development against a remote Kubernetes or OpenShift cluster. Prior to 2.31.0, the Traffic Manager gRPC API on port 8081 accepts unauthenticated cluster-network callers, ArriveAsClient stores a caller-supplied Namespace using only the ManagesNamespace manager watchlist check, and CreateIntercept can target any managed namespace without checking the session's Kubernetes RBAC. An attacker operating any pod with network access to the manager can register in an arbitrary managed namespace, create service intercepts, receive intercepted traffic, and obtain the victim pod's complete container environment, including secrets, tokens, and API keys. The default cluster-wide deployment manages all namespaces. This vulnerability is fixed in 2.31.0.

### References

- [https://github.com/telepresenceio/telepresence/security/advisories/GHSA-j8j4-rw65-56r6](https://github.com/telepresenceio/telepresence/security/advisories/GHSA-j8j4-rw65-56r6) (`x_refsource_CONFIRM`)
- [https://github.com/telepresenceio/telepresence/pull/4217](https://github.com/telepresenceio/telepresence/pull/4217) (`x_refsource_MISC`)
- [https://github.com/telepresenceio/telepresence/commit/04ec3464fe8878fdc96420cdc8036edefa0dc9ae](https://github.com/telepresenceio/telepresence/commit/04ec3464fe8878fdc96420cdc8036edefa0dc9ae) (`x_refsource_MISC`)
- [https://github.com/telepresenceio/telepresence/commit/36458b65a010d2b316af48cd90e193ba190785d9](https://github.com/telepresenceio/telepresence/commit/36458b65a010d2b316af48cd90e193ba190785d9) (`x_refsource_MISC`)
- [https://github.com/telepresenceio/telepresence/commit/6871235b674a6e843908d09696354c4b0f91578c](https://github.com/telepresenceio/telepresence/commit/6871235b674a6e843908d09696354c4b0f91578c) (`x_refsource_MISC`)
- [https://github.com/telepresenceio/telepresence/releases/tag/v2.31.0](https://github.com/telepresenceio/telepresence/releases/tag/v2.31.0) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `telepresence2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+telepresence2+in%3Atitle))
  - 2.31.2@master
  - 2.27.3@release-26.05

## Affected package maintainers

@mausch, @thesn10, @wrbbz, @Vilsol

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583716
