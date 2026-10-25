From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?If_an_attacker_can_write_to_the_filesystem_of_a_=E2=80=A6?=
Date: Sun, 25 Oct 2026 08:24:21 +0000
Message-ID: <578665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578665
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3167)

## [CVE-2026-113951](https://tracker.security.nixos.org/suggestions/by-id/60641) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113951))

**If an attacker can write to the filesystem of a …**
If an attacker can write to the filesystem of a container k8s cluster container, they can plant an exec credential plugin in /etc/kubernetes/admin.conf. kubectl will run that plugin as the macOS host user the next time someone pulls the cluster's kubeconfig onto the host with container k8s write-config or create and then runs kubectl against it — turning filesystem access inside an untrusted Linux container into arbitrary command execution on the host. This vulnerability is addressed in Container version 1.5.0.

### References

- https://github.com/apple/container/security/advisories/GHSA-44v5-vx46-ghv6

### Additional comment
```
Needs something on stable
```
## Affected packages

- `container` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+container+in%3Atitle+-%3E+in%3Atitle))
  - 1.5.0@master
  - 0.12.3@release-26.05

## Affected package maintainers

@xiaoxiangmoe, @Br1ght0ne

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578665
