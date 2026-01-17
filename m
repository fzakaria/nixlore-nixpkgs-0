From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gradle's failure to disable repositories failing to answer can expose builds to malicious artifacts
Date: Sat, 17 Jan 2026 15:57:43 +0000
Message-ID: <481067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481067
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-22865](https://nvd.nist.gov/vuln/detail/CVE-2026-22865)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0024)
- affected package maintainers: cc @lorenzleutgeb, @chayleaf, @tomodachi94, @FliegendeWurst, @liff, @msgilligan, @britter, @Infinidoge, @JarvisCraft, @rhoriguchi

## Description

Gradle is a build automation tool, and its native-platform tool provides Java bindings for native APIs. When resolving dependencies in versions before 9.3.0, some exceptions were not treated as fatal errors and would not cause a repository to be disabled. If a build encountered one of these exceptions, Gradle would continue to the next repository in the list and potentially resolve dependencies from a different repository. An exception like NoHttpResponseException can indicate transient errors. If the errors persist after a maximum number of retries, Gradle would continue to the next repository. This behavior could allow an attacker to disrupt the service of a repository and leverage another repository to serve malicious artifacts. This attack requires the attacker to have control over a repository after the disrupted repository. Gradle has introduced a change in behavior in Gradle 9.3.0 to stop searching other repositories when encountering these errors.

Affected packages
- `gradle_7` (7.6.6@nixos-25.05, 7.6.6@nixos-unstable)
- `gradle_8` (8.14.3@nixos-25.05, 8.14.3@nixos-unstable)
- `gradle_9` (9.1.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/gradle/gradle/security/advisories/GHSA-mqwm-5m85-gmcv
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481067
