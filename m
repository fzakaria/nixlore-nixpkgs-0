From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/eval: upload maintainer list of all packages as artifact
Date: Fri, 31 Oct 2025 10:48:59 +0000
Message-ID: <456965.r3403673897@nixpkgs.nixlore.dev>
In-Reply-To: <456965@nixpkgs.nixlore.dev>
References: <456965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456965#pullrequestreview-3403673897
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Read commit-by-commit. No substantial feedback on the code per se, and I do think that this is a very useful primitive to have.

I do wonder two things:

1. Asking for all the meta information is going to make our Nix evaluation stats rise a lot. We'll probably see bigger wins in our perf scenarios by doing micro-optimizations now than we would have before.

2. The way that the maintainers list is threaded through the process (eval chunk -> jq -> nixpkgs-eval-$system -> combined-eval -> Nix eval for diff.nix -> writeText -> cp) is really convoluted.

If we were optimizing this, we should apply the `.githubId` filter at the earliest step, in the chunk, and then use that for the maintainers later. It's not at all clear _why_ we're delaying that processing til later.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
