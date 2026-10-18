From: "fifty-six" <fifty-six@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] switch-to-configuration-ng: add check for active user service manager
Date: Sun, 18 Oct 2026 20:40:37 +0000
Message-ID: <575744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575744
X-GitHub-Login: fifty-six
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main desire behind this is fixing [this issue](https://github.com/NixOS/nixpkgs/pull/553446#issuecomment-5690794974) (and then ideally getting the PR un-reverted because I like run0 sessions), where stc wasn't playing well with run0's user service manager in the light state. This adds some code handling that, and swaps the code that was around the race with ssh to be folded in with it.

The more in-depth explanation is:

Currently, switch-to-configuration-ng lists the currently running users, then tries to reload the user service manager for each. While this is usually fine, it fails in the case of user sessions that don't have the `user` [class][0], *or* use a "lighter" user class[^0]. A "nice" example for this (I hit it) is [`run0`][1][^1]. `run0` uses "user-early-light", which *does* cause `GetUsers` to then list `root`, as it then has a session, but user-early-light's session doesn't start the user service manager.

The fix is just to check for the service manager explicitly.

[0]: https://www.freedesktop.org/software/systemd/man/latest/org.freedesktop.login1.html#:~:text=Class%20encodes
[1]: https://github.com/systemd/systemd/blob/ac33190d1f66e870d511827cbed3ebeee2d704c2/src/run/run.c#L1174-L1176

[^0]: If you look at [0] you'll see the docs for what classes there are, which is missing the "lighter" user sessions I've described, but if you go try it with run0 set to have the session on, you'll see it.
```
# busctl get-property org.freedesktop.login1 /org/freedesktop/login1/session/_344 org.freedesktop.login1.Session Class
s "user-early-light"
```
[^1]: run0 as-is in nixpkgs doesn't do this, since it doesn't have startSession = true, which is actually a mismatch from upstream. Stock run0 behavior on other distros will do this though, or you can test with startSession = true.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests]. (nixosTests.switchTest)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

cc: @GrimmTheShrimp and maybe @mjm since you had the issue as well?

Seems good to me though?
https://github.com/user-attachments/assets/96d1c9f2-6e73-4e3f-8ad6-2014f1f20b2d
but I'd always appreciate an extra eye (or two)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575744
base-commit: 7ef5b4df6287d3001d3b8734a3c45b5b3406bdbe
