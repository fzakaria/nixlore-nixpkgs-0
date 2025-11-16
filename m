From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration-ng: fails when stopping services disconnects the fds
Date: Sun, 16 Nov 2025 09:55:43 +0000
Message-ID: <462179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462179
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I try to `switch` a remote system that I'm connecting to over a tunnel set up by autossh, and the autossh daemon is stopped in preparation to the activation (expected), the switch fails with exit code 101 (unexpected: we'd expect the activation to just continue in the `systemd-run` background).

### Steps to reproduce

I have a setup reproducing the issue reliably (https://codeberg.org/raboof/bastion), but the hardware part is not so easy to share ;).

### Expected behaviour

Continue the activation and service startup in the background

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Exit code 101 could refer to the 'Network is unreachable' errno, or to a Rust panic.

However, in both cases we would have expected an error in the target host journal, and we don't see any. My best guess is the error only goes to the (closed) pipe and not to the journal for some reason. I tried wrapping the switch script in nixos/modules/system/activation/switchable-system.nix with:
```
+        # capture stderr in /tmp/out.txt on target system
+        mv $out/bin/switch-to-configuration $out/bin/.switch-wrapped
+        cat >$out/bin/switch-to-configuration <<EOF;
+#!${pkgs.bash}/bin/bash
+
+$out/bin/.switch-wrapped "\$@" <&0 >&1 2>/tmp/out.txt
+EOF
+        chmod a+x $out/bin/switch-to-configuration
```
This seems to work for successful switches, and switches that restart autossh now do successfully start it again (but later fail with error code 2). Not sure what's going on there.

The stderr seems to contain the human-readable switching status:
```
stopping the following units: autossh-hetzner2.service
activating the configuration...
Failed to run activate script
reloading user units for raboof...
restarting sysinit-reactivation.target
starting the following units: autossh-hetzner2.service
the following new units were started: NetworkManager-dispatcher.service
```
### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251116.b1c33fb`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11pre891611.b6a8526db03f"`
 - nixpkgs: `not found`

### Notify maintainers

@jmbaur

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462179
