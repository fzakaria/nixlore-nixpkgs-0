From: "helgeu" <helgeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] azure-cli-extensions.application-insights: relax isodate dependency
Date: Sat, 07 Mar 2026 07:45:19 +0000
Message-ID: <497478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497478
X-GitHub-Login: helgeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The `application-insights` extension for `azure-cli` requires `isodate~=0.6.0` but nixpkgs now has `isodate 0.7.2` since commit ed0818973867f0870d1bbf71289fb8675b7d981d.

This causes build failures:
```
Checking runtime dependencies for application_insights-2.0.0b1-py2.py3-none-any.whl
  - isodate~=0.6.0 not satisfied by version 0.7.2
```

All upstream versions (0.1.x through 2.0.0b1) have this strict constraint, and upstream hasn't updated it.

## Solution

Add `pythonRelaxDeps = [ "isodate" ];` to relax the version constraint, similar to the fix applied for `pysolcast` in commit fd08a22f9f94ca2a259a876bc63acfbda0c35090.

## Testing

- [x] Verified that the extension definition follows existing patterns in `extensions-manual.nix`
- [x] `pythonRelaxDeps` is already used by other extensions in this file (`confcom`, `ssh`)

Fixes #497475

---
*Investigation and fix assisted by Claude Opus 4.5*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497478
base-commit: 76f7a794b3d4d397b0ce13ffc8834fdccbd41d0d
