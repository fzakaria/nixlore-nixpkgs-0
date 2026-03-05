From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] tree-sitter: fix pkgsStatic build
Date: Thu, 05 Mar 2026 14:15:26 +0000
Message-ID: <496892.r3896940126@nixpkgs.nixlore.dev>
In-Reply-To: <496892@nixpkgs.nixlore.dev>
References: <496892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496892#pullrequestreview-3896940126
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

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

I tried building `pkgsStatic.tree-sitter` using 2fb7c44e28bdcceb75f53587d0a321fdcf18d9e1 (the tip of `staging-25.11` at the moment). As expected, it failed to build. I then tried building `pkgsStatic.tree-sitter` using the commit from this pull request. It built successfully which indicates that this pull request does successfully fix the bug that it’s trying to fix. Additionally, I tried building `tree-sitter` using this pull request and running `tree-sitter --help`. It seemed to work fine. I was also able to build `tree-sitter.tests` successfully using this pull request.

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
