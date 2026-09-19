From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ToolHive: containerized MCP servers can reach host services via host.docker.internal, enabling lateral movement
Date: Sat, 19 Sep 2026 10:47:36 +0000
Message-ID: <564882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564882
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2677)

## [CVE-2026-58197](https://nvd.nist.gov/vuln/detail/CVE-2026-58197)

**8.8 HIGH** | CVSS:3.1/AV:A/AC:L/PR:N/UI:R/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**ToolHive: containerized MCP servers can reach host services via host.docker.internal, enabling lateral movement**
ToolHive is a utility designed to simplify the deployment and management of Model Context Protocol servers. Prior to ToolHive CLI 0.30.1 and ToolHive Studio 0.38.0, locally run MCP server containers use the default network permission profile without network isolation, permitting access to host.docker.internal while ToolHive API and MCP proxy endpoints are reachable without authentication. A malicious or compromised MCP server can use the Docker gateway to contact host-local services, other ToolHive-managed MCP proxies, or the ToolHive control plane without escaping the container. This access can expose data and logs, invoke sibling MCP tools, alter process or workload state, and disrupt services. ToolHive Studio additionally sends network_isolation as false and overrides the backend's secure isolation default. This issue is fixed in ToolHive CLI 0.30.1 and ToolHive Studio 0.38.0.

### References

- [https://github.com/stacklok/toolhive/security/advisories/GHSA-qg2g-g9w3-m5h8](https://github.com/stacklok/toolhive/security/advisories/GHSA-qg2g-g9w3-m5h8) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/stacklok/toolhive-studio/pull/2469](https://github.com/stacklok/toolhive-studio/pull/2469) (`x_refsource_MISC`)
- [https://github.com/stacklok/toolhive/pull/5583](https://github.com/stacklok/toolhive/pull/5583) (`x_refsource_MISC`)
- [https://github.com/stacklok/toolhive-studio/commit/968182d7f3ee1e55123369e66ad88f82128119b0](https://github.com/stacklok/toolhive-studio/commit/968182d7f3ee1e55123369e66ad88f82128119b0) (`x_refsource_MISC`)
- [https://github.com/stacklok/toolhive/commit/d8f40cb1599b8bf66657f2dfff15bfbfc236e712](https://github.com/stacklok/toolhive/commit/d8f40cb1599b8bf66657f2dfff15bfbfc236e712) (`x_refsource_MISC`)
- [https://github.com/stacklok/toolhive-studio/releases/tag/v0.38.0](https://github.com/stacklok/toolhive-studio/releases/tag/v0.38.0) (`x_refsource_MISC`)
- [https://github.com/stacklok/toolhive/releases/tag/v0.30.1](https://github.com/stacklok/toolhive/releases/tag/v0.30.1) (`x_refsource_MISC`)

### Affected packages

- `toolhive` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+toolhive+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @thrix

### Additional comment
```
Needs a backport
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564882
