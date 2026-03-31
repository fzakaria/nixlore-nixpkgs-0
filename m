From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tautulli: RCE via eval() sandbox bypass using lambda nested scope to escape co_names whitelist check
Date: Tue, 31 Mar 2026 11:53:37 +0000
Message-ID: <505325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505325
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28505](https://nvd.nist.gov/vuln/detail/CVE-2026-28505)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0884)
- affected package maintainers: cc @rhoriguchi

## Description

Tautulli is a Python based monitoring and tracking tool for Plex Media Server. Prior to version 2.17.0, the str_eval() function in notification_handler.py implements a sandboxed eval() for notification text templates. The sandbox attempts to restrict callable names by inspecting code.co_names of the compiled code object. However, co_names only contains names from the outer code object. When a lambda expression is used, it creates a nested code object whose attribute accesses are stored in code.co_consts, NOT in code.co_names. The sandbox never inspects nested code objects. This issue has been patched in version 2.17.0.

Affected packages
- `tautulli` (2.16.0@nixos-25.11, 2.16.1@nixos-unstable)

## Additional comment
```
https://github.com/Tautulli/Tautulli/security/advisories/GHSA-m62j-gwm9-7p8m
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505325
