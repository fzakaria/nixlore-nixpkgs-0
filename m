From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (SimpleEval) Objects (including modules) can leak dangerous modules through to direct access inside the sandbox.
Date: Mon, 16 Mar 2026 10:07:58 +0000
Message-ID: <500364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500364
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32640](https://nvd.nist.gov/vuln/detail/CVE-2026-32640)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0672)
- affected package maintainers: cc @johbo

## Description

SimpleEval is a library for adding evaluatable expressions into python projects. Prior to 1.0.5, objects (including modules) can leak dangerous modules through to direct access inside the sandbox. If the objects you've passed in as names to SimpleEval have modules or other disallowed / dangerous objects available as attrs. Additionally, dangerous functions or modules could be accessed by passing them as callbacks to other safe functions to call. The latest version 1.0.5 has this issue fixed. This vulnerability is fixed in 1.0.5.

Affected packages
- `python312Packages.simpleeval` (1.0.3@nixos-25.11)
- `python313Packages.simpleeval` (1.0.3@nixos-25.11, 1.0.3@nixos-unstable)
- `python314Packages.simpleeval` (1.0.3@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/danthedeckie/simpleeval/security/advisories/GHSA-44vg-5wv2-h2hg
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500364
