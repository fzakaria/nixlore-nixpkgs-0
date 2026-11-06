From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allowing `buildGoLatestModule`
Date: Fri, 06 Nov 2026 11:39:32 +0000
Message-ID: <583979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583979
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear @NixOS/golang maintainers:
I've noticed a recent increase in go package bumps trying to switch to using `buildGoLatestModule`:

* https://github.com/NixOS/nixpkgs/pull/579861
* https://github.com/NixOS/nixpkgs/pull/566399
* https://github.com/NixOS/nixpkgs/pull/562748
* https://github.com/NixOS/nixpkgs/pull/562642

But the use of `go_latest` and `buildGoLatestModule` is restricted within nixpkgs according to the [Go toolchain/builder upgrade policy](https://github.com/NixOS/nixpkgs/blob/aaa4df07e84903c57f264e5b39682ac0c2039d16/pkgs/build-support/go/README.md#go-toolchainbuilder-upgrade-policy). The result is automated package updates failing, requiring having to manually pin a newer go version with e.g. `buildGo127Module`. This pin in turn has to be later relaxed again come time to remove that go version from the tree, but then the original reason for pinning that go version may have been forgotten.

[The frustration](https://github.com/NixOS/nixpkgs/pull/579861#discussion_r4419414099) is understandable. Some maintainers would prefer to just follow `buildGoLatestModule`, other may prefer to encode intent with e.g. a `buildGo127OrLaterModule`.

1. Is it possible to allow using `buildGoLatestModule` or split it into say a `buildGoLatestModule` and `buildGoNextModule`? _(where one is advanced without high rebuild counts and the other advanced once deemed working.)_
2. Is it possible to introduce aliases like `buildGo127OrLaterModule` that semantically encode no upper version bound?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583979
