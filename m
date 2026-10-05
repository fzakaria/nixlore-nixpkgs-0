From: "videda" <videda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cloud-init: fix writing ssh host key to console
Date: Mon, 05 Oct 2026 22:45:50 +0000
Message-ID: <570654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570654
X-GitHub-Login: videda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cloud-init expects a helper script under a `cloud-init` subdirectory of `libexec`, while the nixpkgs cloud-init package installs it directly under `libexec`. The effect is that SSH host keys and fingerprints are not printed to the console.

More precisely, the `cloudinit/config/cc_keys_to_console.py` module uses a helper to print the ssh host public keys and fingerprints to console. It expects that helper at `<libexec>/cloud-init/write-ssh-key-fingerprints`, but this package installs it at `<libexec>/write-ssh-key-fingerprints` instead, producing this warning (`journalctl -u cloud-final`):
```
cc_keys_to_console.py[WARNING]: Unable to activate module keys-to-console, helper tool not found at /nix/store/<...>-cloud-init-25.2/lib/python3.13/site-packages/cloudinit/distros/../../../../../libexec/cloud-init/write-ssh-key-fingerprints
```
Fix this by installing the helper under the `cloud-init` subdirectory, and updating the `wrapProgram` loop to match the new path.

Also adds a regression test to `nixos/tests/cloud-init.nix`.

It was confirmed that the tests fail without the fix and pass with it. It was also checked in the nixpkgs-review shell that the path constructed in cc_keys_to_console.py now actually exists. The fix (as a local overlay) was also validated on a cloud vm: the SSH host keys now correctly show up on the serial console, letting the cloud provider pick them up.

Assisted-by: Claude Code (Claude Sonnet 5)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570654
base-commit: 5fcd24bc07a2b9ec71c1191bac99875fcdffbe1b
