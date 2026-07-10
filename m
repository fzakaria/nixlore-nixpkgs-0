From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: switch to extendMkDerivation
Date: Fri, 10 Jul 2026 07:49:24 +0000
Message-ID: <539137.c4933177659@nixpkgs.nixlore.dev>
In-Reply-To: <539137@nixpkgs.nixlore.dev>
References: <539137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539137#issuecomment-4933177659
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I had not thought that we could avoid rebuilds if a PR replaced `runCommand` first, that's a great idea!

Could you split away the `installPhase`-related changes (to a local branch or another PR) for now? In case you would like to pass additional arguments (e.g., pass `basicEnv` directly), I can do it in PR #540237 also to make this PR rebuild-free after rebasing.

As suggested in https://github.com/NixOS/nixpkgs/pull/539137#discussion_r3549988737 , the `postBuild` is *not* passed to the result derivation, but to `basicEnv` (taken by `buildEnv`).
