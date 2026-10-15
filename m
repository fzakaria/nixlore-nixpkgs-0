From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: util-linux mount target TOCTOU allows local privilege escalation
Date: Thu, 15 Oct 2026 09:56:26 +0000
Message-ID: <574389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574389
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3056)

## [CVE-2026-53613](https://tracker.security.nixos.org/suggestions/by-id/54675) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-53613))

**7.0 HIGH** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**util-linux mount target TOCTOU allows local privilege escalation**
util-linux is a random collection of Linux utilities. In util-linux 2.17 through 2.41.6 and 2.42 through 2.42.3, and in 2.42.4 when the legacy `mount(2)` path is used without `/proc`, restricted non-root `mount` requests validate an `/etc/fstab` target before the mount operation re-resolves that pathname. A local low-privileged user authorized by an fstab `user` or `users` entry whose target has an attacker-writable ancestor can use `renameat2(RENAME_EXCHANGE)` to swap a path component and redirect an authorized mount to a root-owned location, such as mounting attacker-controlled content over `/etc/sudoers.d`, and thereby gain root privileges. Versions 2.41.5 and 2.42.2 pin targets for the new mount API, and 2.42.4 pins legacy targets through `/proc/self/fd`; the documented legacy fallback without `/proc` remains affected.

### References

- [https://github.com/util-linux/util-linux/security/advisories/GHSA-8gj5-72r3-428g](https://github.com/util-linux/util-linux/security/advisories/GHSA-8gj5-72r3-428g) (`x_refsource_CONFIRM`)
- [https://github.com/util-linux/util-linux/commit/0b010025a0e429bc80355c94db86a843395d49e2](https://github.com/util-linux/util-linux/commit/0b010025a0e429bc80355c94db86a843395d49e2) (`x_refsource_MISC`)
- [https://github.com/util-linux/util-linux/commit/0d3d55975aa3492c62fd345eac38f41cd166c0b0](https://github.com/util-linux/util-linux/commit/0d3d55975aa3492c62fd345eac38f41cd166c0b0) (`x_refsource_MISC`)
- [https://github.com/util-linux/util-linux/commit/2c773f336134acf016e639abb6f12ba7341fe4b8](https://github.com/util-linux/util-linux/commit/2c773f336134acf016e639abb6f12ba7341fe4b8) (`x_refsource_MISC`)
- [https://github.com/util-linux/util-linux/commit/39fef62bf3226abb6bb018fa8750afa0327e84b4](https://github.com/util-linux/util-linux/commit/39fef62bf3226abb6bb018fa8750afa0327e84b4) (`x_refsource_MISC`)
- [https://github.com/util-linux/util-linux/commit/472cc3fb2d4d47cca7aab2e0b59eb3fb8a9359ec](https://github.com/util-linux/util-linux/commit/472cc3fb2d4d47cca7aab2e0b59eb3fb8a9359ec) (`x_refsource_MISC`)
- [https://github.com/util-linux/util-linux/commit/646fb66603d10a7ac337e14f566f1af48e3107c9](https://github.com/util-linux/util-linux/commit/646fb66603d10a7ac337e14f566f1af48e3107c9) (`x_refsource_MISC`)
- [https://github.com/util-linux/util-linux/commit/708d1b3c51932dc5ba8082c7368187715e6a8d78](https://github.com/util-linux/util-linux/commit/708d1b3c51932dc5ba8082c7368187715e6a8d78) (`x_refsource_MISC`)
- [https://github.com/util-linux/util-linux/commit/78a860982e036f38fe9c0b3344998df5ac2c2ff5](https://github.com/util-linux/util-linux/commit/78a860982e036f38fe9c0b3344998df5ac2c2ff5) (`x_refsource_MISC`)
- [https://github.com/util-linux/util-linux/commit/85d16b341f7232c9dbb4884b632e1e956584bee9](https://github.com/util-linux/util-linux/commit/85d16b341f7232c9dbb4884b632e1e956584bee9) (`x_refsource_MISC`)
- [https://github.com/util-linux/util-linux/commit/a9508d216eb8977979102782672e0470cc9bf2a2](https://github.com/util-linux/util-linux/commit/a9508d216eb8977979102782672e0470cc9bf2a2) (`x_refsource_MISC`)
- [https://github.com/util-linux/util-linux/releases/tag/v2.41.5](https://github.com/util-linux/util-linux/releases/tag/v2.41.5) (`x_refsource_MISC`)
- [https://github.com/util-linux/util-linux/releases/tag/v2.42.2](https://github.com/util-linux/util-linux/releases/tag/v2.42.2) (`x_refsource_MISC`)
- [https://github.com/util-linux/util-linux/releases/tag/v2.42.4](https://github.com/util-linux/util-linux/releases/tag/v2.42.4) (`x_refsource_MISC`)

## Affected packages

- `util-linux` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+util-linux+in%3Atitle+-%3E+in%3Atitle))
  - 2.42.3@master
  - 2.41.1@release-25.05
  - 2.41.4@release-25.11
  - 2.42.3@release-26.05

## Affected package maintainers

@pyrox0, @andir, @numinit, @balsoft

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574389
