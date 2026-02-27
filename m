From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spin has memory leaks in various WIT interfaces
Date: Fri, 27 Feb 2026 11:41:58 +0000
Message-ID: <494754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494754
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27887](https://nvd.nist.gov/vuln/detail/CVE-2026-27887)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0412)
- affected package maintainers: cc @MGlolenstine

## Description

Spin is an open source developer tool for building and running serverless applications powered by WebAssembly. When Spin is configured to allow connections to a database or web server which could return responses of unbounded size (e.g. tables with many rows or large content bodies), Spin may in some cases attempt to buffer the entire response before delivering it to the guest, which can lead to the host process running out of memory, panicking, and crashing. In addition, a malicious guest application could incrementally insert a large number of rows or values into a database and then retrieve them all in a single query, leading to large host allocations. Spin 3.6.1, SpinKube 0.6.2, and `containerd-shim-spin` 0.22.1 have been patched to address the issue. As a workaround, configure Spin to only allow access to trusted databases and HTTP servers which limit response sizes.

Affected packages
- `fermyon-spin` (3.5.0@nixos-25.11, 3.5.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/spinframework/spin/security/advisories/GHSA-mv4f-6ffm-32wx
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494754
