From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: usbguard
Date: Wed, 02 Dec 2026 14:39:46 +0000
Message-ID: <596649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596649
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

USBGuard seems like an excellent defence-in-depth solution, but it's a fairly risky thing to configure, since it can result in blocking devices which may be necessary to get things done, such as a keyboard. It's also difficult to test thoroughly, whether manually or automatically (see `nixos/tests/usbguard.nix`):

- Understanding how to add devices to QEMU and how USBGuard reports status is needed before testing can begin.
- Testing each rule exhaustively could be prohibitive.

### Proposed solution

Some suggestions:

- [ ] Add a wiki page for USBGuard, explaining how to achieve common use cases. For example:
   - How to use `usbguard generate-policy` to create rules.
   - How to write your own NixOS tests for important devices, to avoid breaking your system even temporarily.
   - How to add a device at runtime using the CLI.
   - Are rules added at runtime persisted somewhere? If so, where? If not, when are the rules flushed? When unplugging? When logging out? When restarting the usbguard service?
   - How to configure at least one desktop manager to show an interactive dialogue to allow or deny access when plugging in a new device.
- [ ] Expand documentation for [services.usbguard.*](https://search.nixos.org/options?channel=unstable&query=services.usbguard.&type=options)
   - The `enable` option should explain what the user should expect to happen if they enable USBGuard and configure nothing else in `services.usbguard`. I'm not sure whether this will change basically nothing, or result in every device being denied access.
   - `dbus.enable` should explain what it's used for. On my system it looks like it resulted in an extra rule, `allow id *:* label "GNOME_SETTINGS_DAEMON_RULE"`. If I understand correctly, that allows every single device, and seems like it would defeat the purpose. If additional steps are needed, they should be done automatically or explained here.
   - Explain whether `IPCAllowedUsers` or `IPCAllowedGroups` are necessary for allowing new devices at runtime without root access.

### Notify maintainers

@fpletz @tnias

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596649
