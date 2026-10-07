From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vmTools.runInLinuxVM: record the builder's exit status when it fails
Date: Wed, 07 Oct 2026 21:32:27 +0000
Message-ID: <571508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571508
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 97ed6b4565e76 (Nov 2024), `stage2Init` runs under `set -euo pipefail`. When the builder inside the VM fails, the script exits before it writes `in-vm-exit`. PID 1 then dies and the kernel panics, and the host reports only:

```
Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
...
Virtual machine didn't produce an exit code.
error: builder for '...' failed with exit code 1
```

So every failing `runInLinuxVM` build, including `runInLinuxImage`, disk image builders and `make-disk-image`, looks like a VM crash rather than a failed command. This records the builder's status explicitly, so the build fails with the builder's own exit code again, without the panic.

## How to test

This needs KVM. Save the following as `test-exit-status.nix` at the root of a nixpkgs checkout of this branch:

```nix
# A command that fails inside the VM. The build should fail with its exit code, 3.
{
  pkgs ? import ./. { },
}:
pkgs.vmTools.runInLinuxVM (
  pkgs.runCommand "fails-with-3" { } ''
    echo "about to exit 3"
    exit 3
  ''
)
```

Then:

```console
$ nix-build test-exit-status.nix
...
about to exit 3
error: Cannot build '/nix/store/...-fails-with-3.drv'.
       Reason: builder failed with exit code 3.
```

On master the same build ends in a kernel panic, "Virtual machine didn't produce an exit code." and `builder failed with exit code 1`.

Builds that succeed are unaffected:

```console
$ nix-build -A tests.vmTools.buildHelloInVM -A tests.vmTools.buildStructuredAttrsHelloInVM
```

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571508
base-commit: 6a8196756aab924f46fe3be35e931882e0304dd1
