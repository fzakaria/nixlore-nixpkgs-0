From: "Mutasem-mk4" <Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] nixos/artifacts: backend-agnostic secret management interface
Date: Wed, 13 May 2026 02:20:51 +0000
Message-ID: <519619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519619
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces \security.artifacts\, a backend-agnostic abstraction layer for managing secrets in NixOS. It decouples NixOS service modules from specific secret providers like sops-nix, agenix, or systemd-creds.

## Motivation
Currently, NixOS modules often hardcode support for specific secret managers or leave users to manually pass paths. This forces users into vendor lock-in or fragile configuration.

## Implementation
- Introduces \security.artifacts.secrets.<name>\ options.
- Includes provider backends: \sops-nix\, \genix\, \systemd-creds\, and a \dummy\ backend for CI/CD environments.
- Implements strict evaluation-time assertions ensuring secrets never leak into the Nix store.
- Adds comprehensive \
ixosTest\ coverage validating permissions, target ordering, and dummy provisioners.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519619
base-commit: 54402b393940b01e061a866ac1448bd209425501
