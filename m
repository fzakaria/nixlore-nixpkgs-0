From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] vmTools: fix makeImageTestScript, add `run-vm --shell`, quiet virtiofsd
Date: Wed, 07 Oct 2026 22:16:15 +0000
Message-ID: <571522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571522
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes and small improvements to how vmTools VMs are started by hand:

- **`vmTools.makeImageTestScript` boots again.** Since the move from 9p to virtiofs, the script could not start a VM. It never started the `virtiofsd` daemons that `qemuCommandLinux` connects to, so QEMU exited at once with `Failed to connect to 'virtio-store.sock': No such file or directory`. Fixing that exposed two more problems: QEMU had no shared memory backend, which vhost-user-fs needs, and stage 2 sources `$stdenv/setup`, which the script never exported. The `virtiofsd` startup is now a single snippet shared with `runInLinuxVM`'s `run-vm`, so the two cannot drift apart again.

- **`./run-vm --shell`.** A failed build kept with `-K` leaves a `run-vm` script behind, and the docs promise it drops you into a shell to debug. It only does that when the VM has a disk image, because the "already ran once" marker lives on that disk. With the default tmpfs root, it just runs the build again. `./run-vm --shell` now always boots into an interactive shell in the build's environment. The shell's greeting also says how to power the VM off, since a distribution image may have no `poweroff` on `PATH`.

- **Quieter `virtiofsd`.** Every VM build logged ten lines from it. Two were warnings that file handles were unavailable: they need `CAP_DAC_READ_SEARCH`, which a build never has, so `virtiofsd` always fell back to O_PATH file descriptors. The rest were connect/disconnect messages. It now runs with `--inode-file-handles=never --log-level warn`.

- **`vmTools.runInLinuxImage` defaults `diskImageFormat` to `"qcow2"`.** Every image vmTools builds is qcow2, but leaving the attribute out failed with `error: attribute 'diskImageFormat' missing`, pointing into vmTools' internals.

Related: #571508, #571511 and #571513.

## How to test

All of this needs KVM. Run the commands from the root of a nixpkgs checkout of this branch.

### `makeImageTestScript`

Save as `test-launcher.nix`:

```nix
# An interactive launcher for the Debian 13 image. Run it as `./result scratch.qcow2`.
{
  pkgs ? import ./. { },
}:
pkgs.vmTools.makeImageTestScript pkgs.vmTools.diskImages.debian13x86_64
```

Then:

```console
$ nix-build test-launcher.nix
$ ./result /tmp/scratch.qcow2
...
Starting interactive shell...
(To run the original builder: $origBuilder $origArgs)
(To power off the VM: /nix/store/...-busybox-1.37.0/bin/poweroff -f, or Ctrl-A X)
bash-5.3# cat /etc/debian_version
13.2
bash-5.3# ls /nix/store | head -1
```

Leave with the `poweroff -f` command it prints, or Ctrl-A X. The scratch file holds the session's changes to the image; delete it afterwards. On master, QEMU exits immediately with `Failed to connect to 'virtio-store.sock'`.

### `run-vm --shell`

Save as `test-fails.nix`:

```nix
# A command that fails inside the VM.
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

Then build it with `-K`, copy the kept directory somewhere writable (it belongs to the build user, and a few of its files cannot be read; they are not needed), and run `run-vm` from the copy:

```console
$ nix-build -K test-fails.nix
...
note: keeping build directory "/nix/var/nix/builds/nix-.../build"
$ cp -r /nix/var/nix/builds/nix-.../build /tmp/kept
$ cd /tmp/kept && ./run-vm --shell
...
Starting interactive shell...
bash-5.3# ls /tmp
env-vars  xchg
```

Plain `./run-vm` still runs the build again, as before.

(Until #571508 lands, a failing build inside the VM is reported as "Virtual machine didn't produce an exit code." instead of exit code 3; that does not affect this test.)

### Quieter `virtiofsd`

```console
$ nix-build -A tests.vmTools.buildHelloInVM
$ nix log "$(nix-build -A tests.vmTools.buildHelloInVM)" | grep -c virtiofsd
0
```

On master the same log has ten `virtiofsd` lines.

### `diskImageFormat` default

Save as `test-image-format.nix`:

```nix
# runInLinuxImage without diskImageFormat: every vmTools image is qcow2.
{
  pkgs ? import ./. { },
}:
pkgs.vmTools.runInLinuxImage (
  pkgs.runCommand "debian-version" { diskImage = pkgs.vmTools.diskImages.debian13x86_64; } ''
    cat /etc/debian_version | tee $out
  ''
)
```

```console
$ nix-instantiate test-image-format.nix   # on master: error: attribute 'diskImageFormat' missing
$ nix-build test-image-format.nix
...
13.2
```

### Existing tests

```console
$ nix-build --keep-going -A tests.vmTools.buildHelloInVM -A tests.vmTools.checkPerlInstalledInDebian
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571522
base-commit: 44039ae7899749d826db572e19cc8dcf6bf532ce
