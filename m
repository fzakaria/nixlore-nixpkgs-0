From: "hddq" <hddq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/corosync-qnetd: init module
Date: Thu, 16 Jul 2026 01:53:45 +0000
Message-ID: <542432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542432
X-GitHub-Login: hddq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Corosync Qnetd (corosync-qnetd) is a daemon running outside of the cluster with the purpose of providing a vote to the corosync-qdevice model net. It's designed to support multiple clusters and be almost configuration and state free.

This adds a new NixOS module for `corosync-qnetd`.

Tested extensively by:
1. Running the NixOS VM test locally (`nixosTests.corosync-qnetd`).
2. Deploying to an `aarch64-linux` NixOS cloud VPS and configuring it as a Qdevice against a live Proxmox VE cluster.

*Assisted-by: Antigravity (Gemini 3.1 Pro)*

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542432
base-commit: 7ea98b5a7165626d1d4fb936f116616a57e608bc
