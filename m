From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache BuildStream: path traversal via unvalidated CAS Directory
Date: Fri, 27 Nov 2026 13:59:25 +0000
Message-ID: <594158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594158
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3694)

## [CVE-2026-104813](https://tracker.security.nixos.org/suggestions/by-id/78158) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-104813))

**Apache BuildStream: path traversal via unvalidated CAS Directory**
Improper limitation of a pathname to a restricted directory ('path traversal') vulnerability in Apache BuildStream allows malicious or compromised artifact or execution servers to write files on the host, with the privileges of the user running BuildStream, as part of `bst artifact checkout`.

The impact of this issue is mitigated by:

  *  BuildStream projects should only use trusted servers for remote cache and remote execution as otherwise the build output can also not be trusted

This issue affects Apache BuildStream: through 2.8.1.
Users are recommended to upgrade to version 2.8.2, which fixes the issue.

### References

- https://lists.apache.org/thread.html/7l4mswynvvf3z9jp43kyky2zh23y98tt (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/11/24/9

## Affected packages

- `buildstream` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+buildstream+in%3Atitle))
  - 2.8.1@master
  - 2.8.1@release-26.05
  - 2.8.1@release-26.11

## Affected package maintainers

@shymega

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594158
