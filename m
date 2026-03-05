From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: SourcelessFileLoader does not use io.open_code()
Date: Thu, 05 Mar 2026 17:01:03 +0000
Message-ID: <496940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496940
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-2297](https://nvd.nist.gov/vuln/detail/CVE-2026-2297)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0521)
- affected package maintainers: cc @mweinelt, @natsukium

## Description

The import hook in CPython that handles legacy *.pyc files (SourcelessFileLoader) is incorrectly handled in FileLoader (a base class) and so does not use io.open_code() to read the .pyc files. sys.audit handlers for this audit event therefore do not fire.

Affected packages

## Additional comment
```
Upstream issue: https://github.com/python/cpython/issues/145506
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496940
