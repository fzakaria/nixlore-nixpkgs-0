From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Sun, 21 Jun 2026 15:19:14 +0000
Message-ID: <528074.c4762411257@nixpkgs.nixlore.dev>
In-Reply-To: <528074@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#issuecomment-4762411257
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't seen an answer to how you plan to mitigate the impact on LLVM maintainance within nixpkgs, as has been stated before.

We found a nice solution, have it here working. Bootstrap chain builds 1 bootstrap llvm that is shared on the chain. final compiler is system linked.

One caveyard I found was that the compiler settings we are using by default are totally unoptimized with quite a regression.

I was able to enable some options, but then I had to spawn the #532479 LTO branch for libLLVM.

Will go back to this soon when I have some time
