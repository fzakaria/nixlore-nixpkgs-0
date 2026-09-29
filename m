From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: run the pytest suite as a NixOS VM test
Date: Tue, 29 Sep 2026 15:35:36 +0000
Message-ID: <567691.c5893459001@nixpkgs.nixlore.dev>
In-Reply-To: <567691@nixpkgs.nixlore.dev>
References: <567691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567691#issuecomment-5893459001
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran the `passthru.tests.pytest` container test on this branch and it fails at container startup:

```
Failed to clone /dev/fuse: No such file or directory
...
subprocess.CalledProcessError: Command '[... chattr -i .../var/empty]' returned non-zero exit status 1.
...
test_driver.errors.MachineError: systemd-nspawn process exited unexpectedly
```

`containers.machine` in the NixOS test framework runs the `systemd-nspawn` container directly inside the Nix build sandbox — there's no QEMU VM layer here (the derivation's `requiredSystemFeatures` is `nixos-test uid-range`, no `kvm`). The Nix build sandbox's own `/dev` is minimal (`null`, `zero`, `full`, `random`, `urandom`, ...) and has no `/dev/fuse` node to bind-mount from, so `--bind=/dev/fuse` fails before the container even starts.

This means real FUSE-backed staging can't be exercised from a container nested in the Nix sandbox — there's no `/dev/fuse` available to bind in the first place, unlike the previous VM-based version of this test (`nodes.machine` + `programs.fuse.enable`), which got a real kernel-backed `/dev/fuse` from the VM's own devtmpfs and was verified passing.

I also tried creating the device node directly inside the container (`systemd.tmpfiles.rules = [ "c /dev/fuse 0666 root root - 10:229" ]`, matching the kernel's `fuse` misc device major/minor) instead of bind-mounting a nonexistent host path, on the theory that character devices are resolved by major:minor rather than requiring a pre-existing host inode. I didn't verify that end-to-end (the Nix sandbox's cgroup device policy may still block actually opening it even if the node exists), and haven't landed it here — leaving the branch on the plain container approach as currently committed.

Worth deciding before merge: pursue the `tmpfiles` device-node workaround further, fall back to `BUILDBOX_STAGER=copy-or-link` for the container test (loses real FUSE coverage), or go back to the VM-based test.
