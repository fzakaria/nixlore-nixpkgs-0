From: "MasterofNull" <MasterofNull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nvd-sync: init
Date: Wed, 25 Mar 2026 04:50:50 +0000
Message-ID: <503255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503255
X-GitHub-Login: MasterofNull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add a new NixOS module for automated CVE synchronization from the NIST National Vulnerability Database (NVD).

## Features

- Periodic CVE data fetching from NVD API 2.0
- Incremental sync with state tracking (only fetches modified CVEs)
- CPE-based product filtering (e.g., filter for Linux kernel CVEs only)
- Automatic kernel CVE extraction for security monitoring
- Full systemd hardening (DynamicUser, sandboxing, restricted syscalls)
- Optional API key support for higher rate limits

## Motivation

Security-conscious NixOS users and organizations need visibility into CVEs affecting their systems. This module provides the foundation for CVE awareness by fetching authoritative data directly from NIST NVD.

## Example Usage

Basic setup:
\`\`\`nix
services.nvd-sync = {
  enable = true;
  extractKernelCves = true;
};
\`\`\`

With API key:
\`\`\`nix
services.nvd-sync = {
  enable = true;
  apiKeyFile = config.sops.secrets.nvd-api-key.path;
  interval = "hourly";
  products = [ "cpe:2.3:o:linux:linux_kernel" ];
};
\`\`\`

## Checklist

- [x] Module follows nixpkgs conventions
- [x] Options have descriptions and examples
- [x] systemd service is hardened (DynamicUser, sandboxing)
- [x] Added to nixos/modules/module-list.nix
- [ ] Documentation (can add if requested)
- [ ] NixOS test (can add if requested)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/503255
base-commit: bdd0b60b21e7acc731931dd3a4ee138ac30cf8a3
