From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kubeshark: MCP `download_file` writes fetched bytes to an unvalidated destination path
Date: Thu, 19 Nov 2026 10:48:40 +0000
Message-ID: <590342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590342
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3513)

## [CVE-2026-129235](https://tracker.security.nixos.org/suggestions/by-id/73315) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-129235))

**5.3 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Kubeshark: MCP `download_file` writes fetched bytes to an unvalidated destination path**
Kubeshark is an eBPF-powered network observability tool for Kubernetes. From 53.1.0 until 53.4.0, the download_file tool in cmd/mcpRunner.go accepts caller-controlled path and dest values, fetches a selected Kubeshark Hub API response, and writes the returned bytes through os.Create(dest) in callDownloadFile without confining the destination. An attacker who influences arguments through an AI agent driving kubeshark mcp can write Hub-supplied bytes to any path writable by the local MCP user and can read captured network traffic from default auth-disabled Hub deployments. The tool is registered without --allow-destructive; reliable code execution is not demonstrated because the bytes are constrained to Hub API responses. Hub-side default authentication remains outside this remediation, so captured traffic can remain readable in default auth-disabled Hub deployments after the local destination-write fix. The destination-write issue is fixed in version 53.4.0.

### References

- [https://github.com/kubeshark/kubeshark/security/advisories/GHSA-gj7r-p794-hhq5](https://github.com/kubeshark/kubeshark/security/advisories/GHSA-gj7r-p794-hhq5) (`x_refsource_CONFIRM`)
- [https://github.com/kubeshark/kubeshark/pull/1957](https://github.com/kubeshark/kubeshark/pull/1957) (`x_refsource_MISC`)
- [https://github.com/kubeshark/kubeshark/commit/a76a1920dc7587be700a17f1592f58a9512ad214](https://github.com/kubeshark/kubeshark/commit/a76a1920dc7587be700a17f1592f58a9512ad214) (`x_refsource_MISC`)
- [https://github.com/kubeshark/kubeshark/releases/tag/v53.4.0](https://github.com/kubeshark/kubeshark/releases/tag/v53.4.0) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `kubeshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kubeshark+in%3Atitle))
  - 53.6.0@master
  - 53.2.3@release-26.05

## Affected package maintainers

@qjoly, @MiniHarinn

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590342
