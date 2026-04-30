From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/haskell/eval-pkg-sets.sh: add script for checking eval
Date: Thu, 30 Apr 2026 10:15:01 +0000
Message-ID: <510902.c4351595528@nixpkgs.nixlore.dev>
In-Reply-To: <510902@nixpkgs.nixlore.dev>
References: <510902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510902#issuecomment-4351595528
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope that we can eventually use [`config.recursionMode`](https://github.com/NixOS/nixpkgs/pull/482817) to always Eval those package sets in CI, even if we don't build them in CI. As mentioned in https://github.com/NixOS/nixpkgs/pull/482817#discussion_r2753956392, the limiting factor will be how CI reports rebuilds right now.

However... than means we could probably do `recurseIntoAttrsWith { hydra = false; search = false; }` on all the non-default haskell package sets and just use `nix-build ci -A eval.singleSystem --arg extraNixpkgsConfig '{ recursionMode = "eval"; }'` to do a full pass over all of them the same way CI does it - chunked and all.

(did not test that)
