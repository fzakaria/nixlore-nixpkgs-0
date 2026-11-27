From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache BuildStream: symlink following via plugin API
Date: Fri, 27 Nov 2026 13:59:33 +0000
Message-ID: <594161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594161
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3697)

## [CVE-2026-111600](https://tracker.security.nixos.org/suggestions/by-id/78207) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-111600))

**Apache BuildStream: symlink following via plugin API**
UNIX symbolic link (symlink) following vulnerability in Apache BuildStream allows source plugins to inadvertently read or write files on the host, with the privileges of the user running BuildStream, via symlinks from malicious or compromised source archives or respositories, as part of source fetching.

The impact of this issue is mitigated by:

  *  BuildStream projects should only use trusted sources in their elements as otherwise the build output can also not be trusted
  *  None of the source plugins in the buildstream, buildstream-plugins or buildstream-plugins-community repositories use the vulnerable `open_file` method

This issue affects Apache BuildStream: through 2.8.1.

Users are recommended to upgrade to version 2.8.2, which fixes the issue.

### References

- https://lists.apache.org/thread.html/ogklnxxl2toqx75o7y0ccqxmt8lxkf01 (`vendor-advisory`)
- http://www.openwall.com/lists/oss-security/2026/11/24/10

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
GitHub: https://github.com/NixOS/nixpkgs/issues/594161
