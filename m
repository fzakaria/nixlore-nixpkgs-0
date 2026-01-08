From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 08 Jan 2026 15:52:01 +0000
Message-ID: <478109.r3640067353@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#pullrequestreview-3640067353
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR introduces support for systemd-nspawn containers as a lightweight alternative to QEMU VMs in the NixOS test framework. The implementation refactors the Python test driver to use an abstract `BaseMachine` class with separate `QemuMachine` and `NspawnMachine` implementations, enabling tests to run both VMs and containers in parallel with shared networking infrastructure.

Key changes:
- Refactored test driver from monolithic `Machine` class to abstract `BaseMachine` with specialized `QemuMachine` and `NspawnMachine` subclasses
- Created new `guest-networking-options.nix` module to share VLAN configuration between QEMU VMs and nspawn containers
- Added `run-nspawn` Python package for managing container lifecycle, networking, and process execution via `nsenter`

### Reviewed changes

Copilot reviewed 25 out of 25 changed files in this pull request and generated 12 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| nixos/tests/test-containers.nix | New test demonstrating basic container startup and VLAN isolation |
| nixos/tests/test-containers-bittorrent.nix | Complex networking test with NAT/UPnP using multiple containers |
| nixos/tests/all-tests.nix | Registers new container tests |
| nixos/modules/virtualisation/qemu-vm.nix | Extracts networking options to shared module |
| nixos/modules/virtualisation/guest-networking-options.nix | New shared networking configuration for VMs and containers |
| nixos/modules/virtualisation/nspawn-container/default.nix | Container profile module with systemd-nspawn configuration |
| nixos/modules/virtualisation/nspawn-container/run-nspawn/ | Python package for container lifecycle management |
| nixos/modules/testing/test-instrumentation.nix | Disables backdoor for containers (not compatible) |
| nixos/lib/testing/nodes.nix | Adds container support alongside nodes with separate defaults |
| nixos/lib/testing/network.nix | Refactors networking to support both VMs and containers |
| nixos/lib/testing/driver.nix | Updates driver build to pass container scripts separately |
| nixos/lib/testing/run.nix | Adds uid-range requirement for container tests |
| nixos/lib/testing/testScript.nix | Minor variable rename for clarity |
| nixos/lib/testing/nixos-test-base.nix | Removes qemu-vm import (now conditional) |
| nixos/lib/test-driver/src/test_driver/machine/__init__.py | Major refactoring: BaseMachine, QemuMachine, NspawnMachine classes |
| nixos/lib/test-driver/src/test_driver/driver.py | Updates driver to handle both VM and container machines |
| nixos/lib/test-driver/src/test_driver/__init__.py | Adds CLI arguments for container support |
| nixos/lib/test-driver/default.nix | Adds systemd and util-linux dependencies |
| nixos/lib/test-script-prepend.py | Updates type hints for new machine classes |
| nixos/lib/testing-python.nix | Adds containers parameter |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
