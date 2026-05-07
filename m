From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incus out-of-bounds panic in snapshot metadata handling allows denial of service
Date: Thu, 07 May 2026 12:20:22 +0000
Message-ID: <517664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517664
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40251](https://nvd.nist.gov/vuln/detail/CVE-2026-40251)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1428)
- affected package maintainers: cc @aanderse, @adamcstephens, @megheaiulian, @herbetom

## Description

Incus is a system container and virtual machine manager. In versions before 7.0.0, missing validation logic in the storage volume import logic allows an authenticated user with access to the storage volume feature to cause the Incus daemon to crash. The backup restore subsystem contains an out-of-bounds panic vulnerability caused by an invalid bounds check when indexing snapshot metadata arrays, and the same flawed pattern also appears in the migration path. When iterating through physical snapshots provided in a backup archive, the loop uses the index to look up corresponding metadata in the parsed `Config.Snapshots` and `Config.VolumeSnapshots` slices. The guard condition `len(slice) >= i-1` is incorrect because it can still evaluate to true when the subsequent slice[i] access is out of bounds.

An attacker can submit a backup archive that contains physical snapshot directories while supplying a tampered `index.yaml` with an empty or truncated snapshot metadata array, causing the daemon to index beyond the end of the metadata slice and crash. Repeated use of this issue can be used to keep Incus offline, causing a denial of service. This issue is fixed in version 7.0.0.

## References

- [https://github.com/lxc/incus/security/advisories/GHSA-4m88-wxj4-9qj6](https://github.com/lxc/incus/security/advisories/GHSA-4m88-wxj4-9qj6) (`x_refsource_CONFIRM`)

Affected packages
- `incus` (6.23.0@nixos-25.11, 6.23.0@nixos-unstable)
- `incus-lts` (6.0.6-unstable-2026-03-27@nixos-25.11, 6.0.6-unstable-2026-03-27@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517664
