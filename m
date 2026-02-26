From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kargo has an Authorization Bypass Vulnerability in Batch Resource Creation API Endpoints
Date: Thu, 26 Feb 2026 14:08:26 +0000
Message-ID: <494382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494382
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27112](https://nvd.nist.gov/vuln/detail/CVE-2026-27112)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0337)
- affected package maintainers: cc @bbigras

## Description

Kargo manages and automates the promotion of software artifacts. From 1.7.0 to before v1.7.8, v1.8.11, and v1.9.3, the batch resource creation endpoints of both Kargo's legacy gRPC API and newer REST API accept multi-document YAML payloads. Specially crafted payloads can manifest a bug present in the logic of both endpoints to inject arbitrary resources (of specific types only) into the underlying namespace of an existing Project using the API server's own permissions when that behavior was not intended. Critically, an attacker may exploit this as a vector for elevating their own permissions, which can then be leveraged to achieve remote code execution or secret exfiltration. Exfiltrated artifact repository credentials can be leveraged, in turn, to execute further attacks. In some configurations of the Kargo control plane's underlying Kubernetes cluster, elevated permissions may additionally be leveraged to achieve remote code execution or secret exfiltration using kubectl. This can reduce the complexity of the attack, however, worst case scenarios remain entirely achievable even without this. This vulnerability is fixed in v1.7.8, v1.8.11, and v1.9.3.

Affected packages
- `kargo` (1.7.5@nixos-25.11, 1.8.6@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/akuity/kargo/security/advisories/GHSA-7g9x-cp9g-92mr
Upstream patch: https://github.com/akuity/kargo/commit/155c6852ffbffa2902f18e6c7add91a846e8d344
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494382
