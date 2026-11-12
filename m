From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [26.05] trayscale: 0.18.9 -> 0.21.0
Date: Thu, 12 Nov 2026 02:13:36 +0000
Message-ID: <586993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586993
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #536595, #569475 and #576958 to `release-26.05`.

trayscale 0.18.9 is broken for everyone on 26.05 since tailscale was bumped to 1.104 in #580040.
tailscale 1.104 dropped the `NotifyRateLimit` and `NotifyInitialNetMap` IPN bus subscription bits.
trayscale 0.18.9 (built against `tailscale.com` v1.96.5) still requests them, so it never connects to tailscaled and keeps logging:

```
ERROR start IPN bus watcher err="400 Bad Request"
```

Asking tailscaled directly shows the reason:

```console
$ curl -s --unix-socket /run/tailscale/tailscaled.sock 'http://local-tailscaled.sock/localapi/v0/watch-ipn-bus?mask=287'
the NotifyRateLimit IPN bus subscription bit is no longer supported
$ curl -s --unix-socket /run/tailscale/tailscaled.sock 'http://local-tailscaled.sock/localapi/v0/watch-ipn-bus?mask=31'
the NotifyInitialNetMap IPN bus subscription bit is no longer supported; seed from NotifyInitialStatus instead
```

Upstream fixed this in v0.20.0 (https://github.com/DeedleFake/trayscale/issues/319).
v0.19.0 still uses `NotifyInitialNetMap`, so the backport has to go up to 0.21.0.

The commits are unmodified `git cherry-pick -x` of the `master` commits, and the resulting `pkgs/by-name/tr/trayscale` is identical to `master`.
#536595 is included only so that the later commits apply cleanly.
For the same reason the backport label on #576958 alone would not have applied.

Tested on x86_64-linux on top of `release-26.05`, against tailscaled 1.104.5:
0.18.9 loops on the error above, 0.21.0 starts without it and the GUI shows up.

Changelogs:

- https://github.com/DeedleFake/trayscale/releases/tag/v0.19.0
- https://github.com/DeedleFake/trayscale/releases/tag/v0.20.0
- https://github.com/DeedleFake/trayscale/releases/tag/v0.21.0

AI disclosure: the investigation, the cherry-picks, the build and this description were done with Claude Code (claude-fable-5-2).
I reviewed the result and checked the GUI myself.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/586993
base-commit: e1d59ff7dc017a5ffb68bf05cc4bc15b595dc21f
