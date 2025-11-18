From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CI: cachix/cachix-action failure (HTTP error 500) blocking the CI checks
Date: Tue, 18 Nov 2025 12:08:05 +0000
Message-ID: <462870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462870
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitHub action `cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad` is failing with networking issue (HTTP error 500), blocking the CI checks for Nixpkgs PRs.

Partial log:
```
Cachix: installing
  /usr/bin/bash -c nix-env --quiet -j8 -iA cachix -f https://cachix.org/api/v1/install
  warning: error: unable to download 'https://cachix.org/api/v1/install': HTTP error 500; retrying in 300 ms
  warning: error: unable to download 'https://cachix.org/api/v1/install': HTTP error 500; retrying in 613 ms
  warning: error: unable to download 'https://cachix.org/api/v1/install': HTTP error 500; retrying in 1407 ms
  warning: error: unable to download 'https://cachix.org/api/v1/install': HTTP error 500; retrying in 2390 ms
  error:
         … while fetching the input 'https://cachix.org/api/v1/install'
  
         error: Failed to open archive (Source threw exception: error: unable to download 'https://cachix.org/api/v1/install': HTTP error 500)
```

Affected workflow example from Nixpkgs PR #462868: https://github.com/NixOS/nixpkgs/actions/runs/19465039883/job/55698706110

Cc:
@NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462870
