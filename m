From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/calibre-web: make calibre package configurable
Date: Fri, 06 Mar 2026 01:25:14 +0000
Message-ID: <497044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497044
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This PR makes the calibre package used by calibre-web configurable via the `services.calibre-web.calibrePackage` option, allowing users to specify which calibre package to use for ebook conversion.

## Motivation

Previously, the module hard-coded `pkgs.calibre` for the ebook-convert binary paths. This meant that users who wanted to use a different version of calibre (e.g., from a newer nixpkgs branch) could only do so via overlays, and could not configure it directly through the module options.

For example, when calibre 8.16.2 failed to build due to qtbase6-setup-hook issues (#493843), users had to resort to overlays to use a working version. With this change, users can simply set:

```nix
services.calibre-web = {
  enable = true;
  enableBookConversion = true;
  calibrePackage = pkgs.calibre-master;  # or any other calibre derivation
};
```

## Changes

- Add `services.calibre-web.calibrePackage` option (defaults to `pkgs.calibre`)
- Replace hard-coded `pkgs.calibre` with `cfg.calibrePackage`

## Testing

- [x] Nix syntax check passed
- [x] Backward compatible (default behavior unchanged)

## Related Issues

Related to #493843

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497044
base-commit: f295bf67b1491f7374578fb0db0449b997073a08
