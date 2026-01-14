From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Wed, 14 Jan 2026 08:25:57 +0000
Message-ID: <479968.r3659469833@nixpkgs.nixlore.dev>
In-Reply-To: <479968@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#pullrequestreview-3659469833
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds comprehensive documentation for the newly introduced systemd-nspawn backend for the NixOS test driver. The documentation helps developers understand when to use containers versus VMs for tests, configure their systems appropriately, write container-based tests, and debug them.

**Changes:**
- Adds two example tests demonstrating container functionality (`test-containers.nix` and `test-containers-bittorrent.nix`)
- Implements systemd-nspawn container support in the test driver with a new `NspawnMachine` class alongside the existing `QemuMachine` class
- Refactors networking and test infrastructure to support both VMs and containers through shared abstractions
- Adds extensive documentation covering container vs. VM trade-offs, configuration options, and debugging approaches

### Reviewed changes

Copilot reviewed 30 out of 30 changed files in this pull request and generated 8 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| nixos/tests/test-containers.nix | Example test demonstrating container networking and VLAN connectivity |
| nixos/tests/test-containers-bittorrent.nix | Complex test showing BitTorrent functionality across containers and VMs |
| nixos/tests/all-tests.nix | Registers the new container tests |
| nixos/modules/virtualisation/qemu-vm.nix | Moves shared networking options to common module |
| nixos/modules/virtualisation/nspawn-container/* | Implements systemd-nspawn container module and run-nspawn Python package |
| nixos/modules/virtualisation/guest-networking-options.nix | Shared networking options for both VMs and containers |
| nixos/modules/testing/test-instrumentation.nix | Disables backdoor for containers (uses nsenter instead) |
| nixos/lib/testing/* | Refactors test infrastructure to support both VMs and containers |
| nixos/lib/test-driver/* | Implements BaseMachine abstraction with QemuMachine and NspawnMachine implementations |
| nixos/doc/manual/development/*.section.md | Comprehensive documentation for writing and debugging container tests |
| nixos/doc/manual/redirects.json | Adds redirects for new documentation sections |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
