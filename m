From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tree-sitter: fix pkgsStatic build
Date: Thu, 05 Mar 2026 13:34:37 +0000
Message-ID: <469985.r3896529454@nixpkgs.nixlore.dev>
In-Reply-To: <469985@nixpkgs.nixlore.dev>
References: <469985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469985#pullrequestreview-3896529454
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/1c0005a20ddc7a7bf30a3d2a90956da696748d51/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

This pull request appears to be a bug fix which means that it is acceptable for releases.

I tried building `pkgsStatic.tree-sitter` using 7e0818ccec5c23a98be90a7e40453de53a86406d (the tip of `release-25.11` at the moment). As expected, it failed to build. I then tried building `pkgsStatic.tree-sitter` using the commit from this pull request. It built successfully which indicates that this pull request does successfully fix the bug that it’s trying to fix.

Additionally, I tried building `tree-sitter` using this pull request and running `tree-sitter --help`. It seemed to work fine. I was also able to build `tree-sitter.tests` successfully using this pull request.

That being said, [the “Changes causing mass rebuilds” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/1c0005a20ddc7a7bf30a3d2a90956da696748d51/CONTRIBUTING.md#changes-causing-mass-rebuilds)

> As a rule of thumb, if the number of rebuilds is **500 or more**, consider targeting the `staging` branch instead of `master`; if the number is **1000 or more**, the pull request causes a mass rebuild, and should target the `staging` branch.

This pull request targets the `release-25.11` branch. The labels for this pull request indicate that this pull request causes 501–1,000 rebuilds which means that we’re definitely in the territory where we should consider targeting the `staging-25.11` branch instead of the `release-25.11` branch (we might even be in the territory where we must target the `staging-25.11` branch since there might be exactly 1,000 rebuilds). Additionally, the description for the “10.rebuild-linux: 501-1000” label says “This PR causes many rebuilds on Linux and should normally target the staging branches.”

With that in mind, I’m going to close this pull request and create a new pull request that targets the `staging-25.11` branch. It might technically be OK according to the rules to merge this pull request into the `release-25.11` branch, but it’s probably better to be safe than sorry here. Besides, this pull request is a backport of [another pull request that targeted the `staging` branch](https://github.com/NixOS/nixpkgs/pull/443375). Someone probably accidentally clicked “backport release-25.11” instead of “backport staging-25.11” when creating this pull request anyway.

EDIT: I just created the new pull request. It’s #496892.
