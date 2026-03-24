From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: fix testScript regressions
Date: Tue, 24 Mar 2026 15:01:36 +0000
Message-ID: <503070.r3999972225@nixpkgs.nixlore.dev>
In-Reply-To: <503070@nixpkgs.nixlore.dev>
References: <503070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503070#pullrequestreview-3999972225
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR fixes NixOS test driver testScript regressions introduced by the recent backend/type refactor by restoring a generic `machines` symbol for test scripts and updating tests to use the new machine types (`BaseMachine`, `QemuMachine`) where runtime-evaluated annotations/class bases require it.

**Changes:**
- Expose `machines` (generic), plus `QemuMachine`/`NspawnMachine` typing symbols into the testScript execution environment.
- Extend the type-hint prepend stub with `machines_qemu` / `machines_nspawn`.
- Update affected NixOS tests to use `BaseMachine`/`QemuMachine` and `machines_qemu` where appropriate.

### Reviewed changes

Copilot reviewed 9 out of 9 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| nixos/tests/systemd-journal-upload.nix | Switches runtime-evaluated annotation from `Machine` to `BaseMachine`. |
| nixos/tests/rtkit.nix | Updates helper annotations to `BaseMachine` to match new driver symbols. |
| nixos/tests/password-option-override-ordering.nix | Uses `machines_qemu` and `QemuMachine` where QEMU-only interactions are required. |
| nixos/tests/pacemaker.nix | Iterates `machines_qemu` for QEMU-only lifecycle operations. |
| nixos/tests/networking-proxy.nix | Updates annotation to `BaseMachine`. |
| nixos/tests/incus/incus_machine.py | Updates wrapper base class to `QemuMachine` so the class base resolves at runtime. |
| nixos/tests/garage/common.nix | Updates helper annotations to `BaseMachine`. |
| nixos/lib/test-script-prepend.py | Adds type-hinted globals for `machines_qemu` / `machines_nspawn`. |
| nixos/lib/test-driver/src/test_driver/driver.py | Exposes `machines` plus `QemuMachine`/`NspawnMachine` symbols to test scripts. |

Comments suppressed due to low confidence (1)
**nixos/tests/incus/incus_machine.py:8**
* `IncusHost` now subclasses `QemuMachine` but it doesn’t run `QemuMachine.__init__` and relies on `__getattr__` delegation to a wrapped machine. This is brittle because any base-class method that writes to instance state (e.g. connection/boot flags) will write to the wrapper, not the wrapped machine, and it can break if `QemuMachine`’s initialization invariants change. Prefer a pure wrapper (no inheritance) with `_parent: QemuMachine` and explicit delegation (or, if inheritance is desired, call `QemuMachine.__init__` and make the wrapper the actual machine).
```
class IncusHost(QemuMachine):
    def __init__(self, base):
        with subtest("Wait for startup"):
            base.wait_for_unit("incus.service")
            base.wait_for_unit("incus-preseed.service")
```
---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
