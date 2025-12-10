From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: fetch tags reproducibly and allow unstable version package to use `git describe`
Date: Wed, 10 Dec 2025 16:34:02 +0000
Message-ID: <466743.c3637953692@nixpkgs.nixlore.dev>
In-Reply-To: <466743@nixpkgs.nixlore.dev>
References: <466743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466743#issuecomment-3637953692
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about inferring those tags?\nAnd how auto-update scripts will integrate with this?

`nix-prefetch-git` now takes `--fetch-submodule-tags subpath` to fetch all tags for a submodule. The corresponding `fetchTags` represintation is `{ "path/to/submodule" = true; }`.

The drawback is NixOS/nix#14675 preventing us from specifying `{ fetchTags = { "" = true; }`.

Update:
- I dropped the `fetchgit` (`fetchTags`) side changes. The all-tag fetching should be limited to `nix-prefetch-git` (or perhaps some adjustment at `fetchgit/builder.sh`).
- I split this part of change to PR #469678 as the requirements and use cases are quite different from the current PR.
