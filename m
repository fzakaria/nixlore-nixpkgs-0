From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: use nixos-render-docs from tree
Date: Fri, 26 Jun 2026 21:10:04 +0000
Message-ID: <535702.c4813464436@nixpkgs.nixlore.dev>
In-Reply-To: <535702@nixpkgs.nixlore.dev>
References: <535702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535702#issuecomment-4813464436
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC the main reason we use the ci-pinned nixpkgs for `nixos-render-docs` is that we build the manual on all PRs, including staging PRs, so we want a revision of the package we can fetch from a binary substituter.[^1]

In the worst case scenario, we could end up needing to build all of stdenv and the python interpreter to be able to build `nixos-render-docs`. This would slow down CI responsiveness and use up a lot of CI minutes, especially when scaled across all PRs.

I get that it's frustrating to wait for ci-pinned bumps before using new features, we have the same friction with things like `nixpkgs-vet` and `nixfmt`.

In terms of testing changes to the `nixos-render-docs` package itself in a PR, that should be no different to any other package; you can build it and all other rebuilds via `nixpkgs-review` or `nixpkgs-review-gha` and you can build it locally and run `result/bin/nixos-render-docs`.

I'm open to finding a better solution, but at a minimum we'd need to consider how it interacts with mass-rebuild PRs and whether it has a significant impact on typical PRs CI responsiveness (currently CI takes ~5m40s).

EDIT: it's also worth considering how we handle the NixOS manual. At first glance [this](https://github.com/NixOS/nixpkgs/blob/3e54d8b11c249ffe553a337467fd6a07e6add796/ci/default.nix#L55) looks like we're using the current Nixpkgs tree for the NixOS `_module.args.pkgs`. If so, and if that's not been an issue, then maybe the same logic applies for the Nixpkgs manual?

[^1]: Currently that's NixOS Cache. The Nixpkgs CI cachix would also be acceptable, _if_ we can be confident the majority of PRs would end up building an identical `nixos-render-docs` drv.
