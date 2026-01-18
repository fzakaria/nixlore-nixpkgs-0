From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dask distributed Vulnerable to Remote Code Execution via Jupyter Proxy and Dashboard
Date: Sun, 18 Jan 2026 13:55:17 +0000
Message-ID: <481316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481316
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-23528](https://nvd.nist.gov/vuln/detail/CVE-2026-23528)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0032)
- affected package maintainers: cc @teh, @cameroncuttingedge

## Description

Dask distributed is a distributed task scheduler for Dask. Prior to 2026.1.0, when Jupyter Lab, jupyter-server-proxy, and Dask distributed are all run together, it is possible to craft a URL which will result in code being executed by Jupyter due to a cross-side-scripting (XSS) bug in the Dask dashboard. It is possible for attackers to craft a phishing URL that assumes Jupyter Lab and Dask may be running on localhost and using default ports. If a user clicks on the malicious link it will open an error page in the Dask Dashboard via the Jupyter Lab proxy which will cause code to be executed by the default Jupyter Python kernel. This vulnerability is fixed in 2026.1.0.

Affected packages
- `python312Packages.distributed` (2025.3.0@nixos-25.05, 2025.11.0@nixos-unstable)
- `python313Packages.distributed` (2025.3.0@nixos-25.05, 2025.11.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/dask/distributed/security/advisories/GHSA-c336-7962-wfj2
Upstream fix: https://github.com/dask/distributed/commit/ab72092a8a938923c2bb51a2cd14ca26614827fa
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481316
