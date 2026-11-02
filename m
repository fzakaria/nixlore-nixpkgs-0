From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] syncthing: 2.1.3 -> 2.1.7
Date: Mon, 02 Nov 2026 12:20:48 +0000
Message-ID: <582191.r5736448874@nixpkgs.nixlore.dev>
In-Reply-To: <582191@nixpkgs.nixlore.dev>
References: <582191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582191#pullrequestreview-5736448874
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/2dbd75467dce4ee083732744b0e07badac809df9/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

I took a look at the changelog for version [2.1.4](https://github.com/syncthing/syncthing/releases/tag/v2.1.4), [2.1.5](https://github.com/syncthing/syncthing/releases/tag/v2.1.5), [2.1.6](https://github.com/syncthing/syncthing/releases/tag/v2.1.6) and [2.1.7](https://github.com/syncthing/syncthing/releases/tag/v2.1.7) of Syncthing. I only saw backwards compatible changes. I didn’t see anything that would be a breaking change so I would say that this Syncthing update is acceptable for backporting.

One thing stuck out as potentially being a breaking change was this item from version 2.1.4’s changelog:

<blockquote><pre>* build: use Go 1.27, minimum version is Go 1.26 by @calmh in https://github.com/syncthing/syncthing/pull/10864</pre></blockquote>

While that might be a breaking change for some users, it wouldn’t be a breaking change for users of Nixpkgs’s `release-26.05` branch. At the moment, [the default `go` package that’s in that branch is Go version 1.26](https://github.com/NixOS/nixpkgs/blob/65654c98b4adf242e282138fb3b732263913a293/pkgs/top-level/all-packages.nix#L7315). People who are using Nixpkgs’s `release-26.05` branch will end up using that version of Go when building Syncthing so we don’t have to care about the fact that building Syncthing with previous versions of Go is no longer supported.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582191 --tests`
Commit: `d163fcf55ebc23407fbaebfd8fe5c8a507a78140`

---
### `x86_64-linux`

  ✅ 6 tests built:

- syncthing.tests.syncthing-init (syncthing-relay.tests.syncthing-init)
- syncthing.tests.syncthing-no-settings (syncthing-relay.tests.syncthing-no-settings)
- syncthing.tests.syncthing (syncthing-relay.tests.syncthing)
- syncthing.tests.syncthing-relay (syncthing-relay.tests.syncthing-relay)
- syncthing.tests.syncthing-guiPassword (syncthing-relay.tests.syncthing-guiPassword)
- syncthing.tests.syncthing-guiPasswordFile (syncthing-relay.tests.syncthing-guiPasswordFile)

  ✅ 5 packages built:

- syncthing
- syncthing-discovery
- syncthing-relay
- syncthingtray-minimal
- syncthingtray

When I ran nixpkgs-review, I did give me an evaluation error for at least one of the `syncthing` package’s tests. As far as I can tell, that error is not related to any of the changes from this pull request (I can reproduce the error even without the changes from this pull request). I have reported that error [here](https://github.com/NixOS/nixpkgs/issues/582208).

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
