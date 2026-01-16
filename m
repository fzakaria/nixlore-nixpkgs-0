From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Fri, 16 Jan 2026 14:07:42 +0000
Message-ID: <480103.c3760187842@nixpkgs.nixlore.dev>
In-Reply-To: <480103@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#issuecomment-3760187842
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sheepforce I added `enableUpdates` flag to package expression arguments — it controls whether package uses immutable files or mutable deployment; this pattern was the simplest to add, consistent with `cudaSupport` toggle, and most common in `nixpkgs`; to add `passthru.immutable` I could:
> 
>     1. rewrite to not use `enableUpdates`, but rather custom function like `buildRuntimeEnv` in `steam`, but I think this would be too much overkill for this simple use-case
> 
>     2. use recursion like `xremap` to self-reference the package — it works and it's a simple addition, but this pattern seems to be very rare in `nixpkgs`, and it leads to misleading package discovery due to recursion (I could call e.g.: `nix-build -A pixinsight.immutable.immutable.unwrapped`)

@sheepforce I found a way to easily add variants to passthru without recursion problem, so I added it.
