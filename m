From: "lineargraph" <lineargraph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: disable reexec when using --store-path
Date: Tue, 29 Sep 2026 08:54:58 +0000
Message-ID: <567871.c5886943233@nixpkgs.nixlore.dev>
In-Reply-To: <567871@nixpkgs.nixlore.dev>
References: <567871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567871#issuecomment-5886943233
X-GitHub-Login: lineargraph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `fe6025c60910564b57bb2a4e2c8bb8a0e84395be`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ✅ 8 packages built:

- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.stable.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng, lixPackageSets.latest.nixos-rebuild-ng)
- nixos-rebuild-ng
- lixPackageSets.lix_2_94.nixos-rebuild-ng
- tests.testers.lycheeLinkCheck.network
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example

---

Additionally i ran `nix-fast-build --file . -A nixos-rebuild-ng.tests`, and all of those passed, also.

An alternative to accepting this extra flag would be silencing the missing config error on rebuild with a storepath, in case one does want to reexec with the new nixos-rebuild from the standard config location in (i think) `/etc/nixos`, but i think the more correct way is probably to not do that.
