From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DeepDiff has Memory Exhaustion DoS through SAFE_TO_IMPORT
Date: Mon, 23 Mar 2026 12:55:20 +0000
Message-ID: <502618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502618
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33155](https://nvd.nist.gov/vuln/detail/CVE-2026-33155)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0727)
- affected package maintainers: cc @Mic92, @doronbehar

## Description

DeepDiff is a project focused on Deep Difference and search of any Python data. From version 5.0.0 to before version 8.6.2, the pickle unpickler _RestrictedUnpickler validates which classes can be loaded but does not limit their constructor arguments. A few of the types in SAFE_TO_IMPORT have constructors that allocate memory proportional to their input (builtins.bytes, builtins.list, builtins.range). A 40-byte pickle payload can force 10+ GB of memory, which crashes applications that load delta objects or call pickle_load with untrusted data. This issue has been patched in version 8.6.2.

Affected packages
- `deepdiff` (8.6.1@nixos-25.11, 8.6.1@nixos-unstable)
- `python312Packages.deepdiff` (8.6.1@nixos-25.11)
- `python313Packages.deepdiff` (8.6.1@nixos-25.11, 8.6.1@nixos-unstable)
- `python314Packages.deepdiff` (8.6.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/qlustered/deepdiff/security/advisories/GHSA-54jj-px8x-5w5q
Upstream patch: https://github.com/qlustered/deepdiff/commit/0d07ec21d12b46ef4e489383b363eadc22d990fb
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502618
