From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gradle fails to disable repositories which can expose builds to malicious artifacts
Date: Sat, 17 Jan 2026 11:39:54 +0000
Message-ID: <480999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480999
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-22816](https://nvd.nist.gov/vuln/detail/CVE-2026-22816)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0017)
- affected package maintainers: cc @lorenzleutgeb, @chayleaf, @tomodachi94, @FliegendeWurst, @liff, @msgilligan, @britter, @Infinidoge, @JarvisCraft, @rhoriguchi

## Description

Gradle is a build automation tool, and its native-platform tool provides Java bindings for native APIs. When resolving dependencies in versions before 9.3.0, some exceptions were not treated as fatal errors and would not cause a repository to be disabled. If a build encountered one of these exceptions, Gradle would continue to the next repository in the list and potentially resolve dependencies from a different repository. If a Gradle build used an unresolvable host name, Gradle would continue to work as long as all dependencies could be resolved from another repository. An unresolvable host name could be caused by allowing a repository's domain name registration to lapse or typo-ing the real domain name. This behavior could allow an attacker to register a service under the host name used by the build and serve malicious artifacts. The attack requires the repository to be listed before others in the build configuration. Gradle has introduced a change in behavior in Gradle 9.3.0 to stop searching other repositories when encountering these errors.

Affected packages
- `gradle_7` (7.6.6@nixos-25.05, 7.6.6@nixos-unstable)
- `gradle_8` (8.14.3@nixos-25.05, 8.14.3@nixos-unstable)
- `gradle_9` (9.1.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/gradle/gradle/security/advisories/GHSA-w78c-w6vf-rw82
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480999
