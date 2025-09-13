From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] switch-to-configuration-ng: wait for `NameOwnerChanged` after systemd `Reexecute`
Date: Sat, 13 Sep 2025 22:38:14 +0000
Message-ID: <442756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442756
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To re-execute a systemd manager interface, the current switch-to-configuration-ng code calls the `org.freedesktop.systemd1.Manager.Reexecute` method on D-Bus.

As noted in a comment, the systemd manager does not reply to that method call (it has the `org.freedesktop.DBus.Method.NoReply` attribute). Instead, to signal when it is done re-executing, it passes its old D-Bus connection socket to the new systemd manager and once the new systemd manager is ready to receive D-Bus messages on the new D-Bus connection socket, it will close the old connection socket. As the old connection socket is closed, the D-Bus daemon [assigns](https://dbus.freedesktop.org/doc/dbus-specification.html#message-bus-overview
) the `org.freedesktop.systemd1` bus name to the new D-Bus connection.

See also https://github.com/systemd/systemd/blob/5bf7438ff025ae05daf1b706f204f31373d5ab82/src/core/dbus-manager.c#L1604-L1608 and https://github.com/systemd/systemd/blob/5bf7438ff025ae05daf1b706f204f31373d5ab82/src/core/dbus.c#L1060-L1065.

The dbus-codegen crate does not support the `org.freedesktop.DBus.Method.NoReply` attribute. What currently
happens in switch-to-configuration-ng is that it blocks until the old connection socket is closed which makes the D-Bus daemon send a `org.freedesktop.DBus.Error.NoReply` error to switch-to-configuration-ng which then unblocks it.

If the systemd manager takes a long time to re-execute (more than 10 seconds), then the method call can also timeout which means that switch-to-configuration-ng will proceed with the next systemd manager method calls, leading to the following error:
```
Error: Failed to restart nixos-activation.service

Caused by:
    Message recipient disconnected from message bus without replying
```
This was observed on a server with a very large number of filesystem mounts that make re-execution take more than 10 seconds.

Use the (`org.freedesktop.DBus.NameOwnerChanged` signal](https://dbus.freedesktop.org/doc/dbus-specification.html#bus-messages-name-owner-changed
) to determine when systemd is done reexecuting and is ready to receive new D-Bus messages again.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/442756
base-commit: a74ebf3f358a0353023d0a2b6b12bebad8fd2d86
