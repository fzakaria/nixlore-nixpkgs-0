From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rofl0r/proxychains-ng <= 4.17 Stack-based Buffer Overflow
Date: Sun, 11 Jan 2026 16:09:57 +0000
Message-ID: <479074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479074
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-34451](https://nvd.nist.gov/vuln/detail/CVE-2025-34451)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0006)
- affected package maintainers: cc @usertam, @ZenithalHourlyRate

## Description

rofl0r/proxychains-ng versions up to and including 4.17 and prior to commit cc005b7 contain a stack-based buffer overflow vulnerability in the function proxy_from_string() located in src/libproxychains.c. When parsing crafted proxy configuration entries containing overly long username or password fields, the application may write beyond the bounds of fixed-size stack buffers, leading to memory corruption or crashes. This vulnerability may allow denial of service and, under certain conditions, could be leveraged for further exploitation depending on the execution environment and applied mitigations.

Affected packages
- `proxychains-ng` (4.17@nixos-25.05, 4.17@nixos-25.11, 4.17@nixos-unstable)

## Additional comment
```
Patch: https://github.com/httpsgithu/proxychains-ng/commit/cc005b7132811c9149e77b5e33cff359fc95512e
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479074
