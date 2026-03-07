From: "helgeu" <helgeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli-extensions.application-insights: fails to build due to isodate version mismatch
Date: Sat, 07 Mar 2026 07:41:50 +0000
Message-ID: <497475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497475
X-GitHub-Login: helgeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`azure-cli-extensions.application-insights` fails to build because it requires `isodate~=0.6.0` but nixpkgs now has `isodate 0.7.2`.

## Steps to reproduce

```nix
{ pkgs, ... }: {
  home.packages = [
    (pkgs.azure-cli.withExtensions [
      pkgs.azure-cli-extensions.application-insights
    ])
  ];
}
```

## Build log

```
Checking runtime dependencies for application_insights-2.0.0b1-py2.py3-none-any.whl
  - isodate~=0.6.0 not satisfied by version 0.7.2
```

## Analysis

- `isodate` was updated from 0.6.1 to 0.7.2 in https://github.com/NixOS/nixpkgs/commit/ed0818973867f0870d1bbf71289fb8675b7d981d
- All versions of the `application-insights` extension (0.1.x through 2.0.0b1) have a strict `isodate~=0.6.0` requirement
- Upstream hasn't updated: https://github.com/Azure/azure-cli-extensions/blob/main/src/application-insights/setup.py
- Similar fix was applied for `pysolcast` in https://github.com/NixOS/nixpkgs/commit/fd08a22f9f94ca2a259a876bc63acfbda0c35090

## Suggested fix

Relax the isodate dependency check for this extension, similar to the pysolcast fix.

## Metadata

- System: darwin (aarch64)
- Nixpkgs channel: unstable

---
*Investigation assisted by Claude Opus 4.5*

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497475
