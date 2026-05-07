From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incus nil-pointer dereference in storage bucket import allows denial of service
Date: Thu, 07 May 2026 12:20:31 +0000
Message-ID: <517666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517666
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40195](https://nvd.nist.gov/vuln/detail/CVE-2026-40195)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1430)
- affected package maintainers: cc @aanderse, @adamcstephens, @megheaiulian, @herbetom

## Description

Incus is a system container and virtual machine manager. In versions before 7.0.0, missing validation logic in the storage bucket import logic allows an authenticated user with access to the storage bucket feature to cause the Incus daemon to crash. The vulnerability is present in the backup metadata handling logic, where the daemon processes the index.yaml file from an imported archive and accesses members of the parsed backup configuration without first verifying that the configuration object was initialized. A malicious or malformed index.yaml that omits the config block causes a nil-pointer dereference during bucket import operations and terminates the daemon. Repeated use of this issue can be used to keep Incus offline, causing a denial of service. This issue is fixed in version 7.0.0.

## References

- [https://github.com/lxc/incus/security/advisories/GHSA-gc7j-g665-rxr9](https://github.com/lxc/incus/security/advisories/GHSA-gc7j-g665-rxr9) (`x_refsource_CONFIRM`)

Affected packages
- `incus` (6.23.0@nixos-25.11, 6.23.0@nixos-unstable)
- `incus-lts` (6.0.6-unstable-2026-03-27@nixos-25.11, 6.0.6-unstable-2026-03-27@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517666
