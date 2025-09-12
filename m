From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS test framework: /dev/console not picked up by test driver log
Date: Fri, 12 Sep 2025 14:08:25 +0000
Message-ID: <442382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442382
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I would expect anything that's written to `/dev/console` to end up in the test log, but afaict it doesn't go anywhere, much like `/dev/null`.

### Steps to reproduce

`nixpkgs/test.nix`
```nix
with import ./. {}; 

testers.runNixOSTest {
  name = "dev-console";
  nodes.machine = { };
  testScript = ''
    machine.succeed("echo HELLO STDERR >&2")
    machine.succeed("echo HELLO /dev/console >/dev/console")
    machine.succeed("sleep 1; echo terminating test; false") # plenty of time for the output to flow out
  '';
}
```
output
```console
$ nix-build test.nix
[...]
machine: (finished: waiting for the VM to finish booting, in 3.38 seconds)
machine # [    2.981185] dbus-daemon[656]: dbus[656]: Unknown username "systemd-timesync" in message bus configuration file
machine # HELLO STDERR
machine: (finished: must succeed: echo HELLO STDERR >&2, in 3.39 seconds)
machine: must succeed: echo HELLO /dev/console >/dev/console
machine # [    3.000379] systemd[1]: Started D-Bus System Message Bus.
machine # [    3.013952] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [    3.014574] systemd[1]: Stopping Host and Network Name Lookups...
machine: (finished: must succeed: echo HELLO /dev/console >/dev/console, in 0.02 seconds)
machine: must succeed: sleep 1; echo terminating test; false
```
### Expected behaviour

Text sent to `/dev/console` reaches the build log. E.g. in the reproducer: `machine # HELLO /dev/console`

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I've used this workaround to get it to work, but that was in a custom image for a revised ec2-image test, and it doesn't seem to apply in normal test hosts.
```
  nodes.machine = {
    boot.kernelParams = lib.mkAfter [ "console=ttyS0" ];
  };
```
### System metadata

Nixpkgs 2cb5fca703732346df373a0563fb5a5dc7a3aea3

Not expected to be system dependent, but the VM host and guest are both x86_64-linux, and they were run in the sandbox.

### Notify maintainers

@tfc (test-driver) @raitobezarius (qemu-vm.nix)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442382
