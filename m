From: "karimKandil0" <karimKandil0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openldap-2.6.13: test017-syncreplication-refresh fails, breaks lutris/wine/bottles
Date: Mon, 04 May 2026 09:12:48 +0000
Message-ID: <516392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516392
X-GitHub-Login: karimKandil0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`openldap-2.6.13` fails to build from source because `test017-syncreplication-refresh` fails during the check phase:

```
test failed - provider and consumer databases differ
>>>>> 00:02:26 Failed   test017-syncreplication-refresh for mdb after 38 seconds
```

This causes a cascade of build failures for any package depending on openldap, most notably `lutris`, `bottles`, and wine-related packages — which are critical for gaming on NixOS.

## Steps to reproduce

Build `lutris` or `bottles` on `nixos-unstable` without a binary cache hit for `openldap-2.6.13`.

## Impact

- `lutris` fails to build
- `bottles` fails to build
- Any wine FHS env depending on openldap fails

## Workaround

Override openldap with `doCheck = false` in your overlays:

```nix
nixpkgs.overlays = [
  (final: prev: {
    openldap = prev.openldap.overrideAttrs (_: { doCheck = false; });
  })
];
```

## Environment

- nixos-unstable as of ~2026-04-30 (`15f4ee4`)
- x86_64-linux

## Fix

Fixed in PR: https://github.com/NixOS/nixpkgs/pull/516445

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516392
