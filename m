From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_Revert_"switch-to-configuration-ng:_wait_for_NameOw?= =?utf-8?q?nerChanged_after_s=E2=80=A6?=
Date: Tue, 30 Sep 2025 14:04:02 +0000
Message-ID: <447487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447487
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…ystemd Reexecute"

This reverts commit 67b8817f26366b93f07be8841ae9001b5af4e246 from #442756 and closes #447360.

That commit introduces a new error where:
- switch-to-configuration-ng spawns the "per-user" switch-to-configuration-ng (the one that does `do_user_switch`).
- That "per-user" switch-to-configuration-ng instance connects to the D-Bus session bus, but the bus is not up yet.
- The D-Bus session bus is configured to use systemd socket activation. The systemd user manager is starting it: this is the `Starting D-Bus User Message Bus...` message in the logs from the linked issue.
- The D-Bus session bus finishes starting. At this point, only switch-to-configuration-ng is connected to it. Systemd is not connected yet because it waits for a ready notification from the D-Bus session bus.
- switch-to-configuration-ng starts listening for a `NameOwnerChanged` signal with the `org.freedesktop.systemd1` bus name.
- Systemd is notified that the D-Bus session bus is ready, so it connects to it and acquires the name `org.freedesktop.systemd1`, which triggers the `NameOwnerChanged` signal that we listen to.
- switch-to-configuration-ng marks systemd as reexecuted, but it's _not started reexecuting yet_.
- Then switch-to-configuration-ng tells systemd to reexecute.
- The loop here is never entered: https://github.com/NixOS/nixpkgs/blob/ec481667d737b1b366ac55d72ec09d101d842533/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs#L989
- switch-to-configuration-ng asks systemd to restart a unit but that fails because systemd is reexecuting and the method call is sent to the old deamon.

The idea with #442756 was to:
1. Remove the timeout for the `Reexecute` method call because it would fail in a non-obvious way when systemd took too much time to execute, and that could happen when there are many .mount units.
2. While we're at it, use the `NameOwnerChanged` signal to determine when systemd is done reexecuting before we proceed with the other systemd calls, instead of waiting for the `Reexecute` method call to error.

But in fact, it seems like 2. is not a good idea. Waiting for the `NameOwnerChanged` signal has the disadvantage of not letting us know if it is due to our `Reexecute` method call or someone else's, or even just systemd that's just connected to the D-Bus in between as is the case here.

It might still be a good idea to increase the timeout for the `Reexecute` method call to fix the original error, but at least let's revert the PR.

I don't know if I should revert the two commits in the PR or just the faulty commit. The other commit is 3b301b11 and is just some refactoring. @jmbaur, tell me if it should be reverted too.

Sorry for that.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/447487
base-commit: 941a243895317ebac68794b5ec5c8936d48b6eea
