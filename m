From: "hclsys" <hclsys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: enable RDMA for all supported platforms
Date: Wed, 27 May 2026 02:36:38 +0000
Message-ID: <524657.c4550749818@nixpkgs.nixlore.dev>
In-Reply-To: <524657@nixpkgs.nixlore.dev>
References: <524657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524657#issuecomment-4550749818
X-GitHub-Login: hclsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice approach — `withRdma ? lib.meta.availableOn stdenv.hostPlatform rdma-core` is the right idiom for "default-on wherever the dependency actually builds," and `lib` + `stdenv` + `rdma-core` are all in scope here so it evaluates cleanly.

One ordering concern worth flagging: this default is only as correct as `rdma-core`'s `meta`. On current `master`, `rdma-core` declares `platforms = lib.platforms.linux` with **no `badPlatforms`**, so `lib.meta.availableOn` returns `true` for *every* Linux host — including `pkgsStatic`. That means `pkgsStatic.libpcap` would now flip `withRdma` on and try to pull in `rdma-core`, which can't build statically (it `dlopen`s provider plugins) — exactly the breakage your companion PR #524621 fixes by adding the static targets to `rdma-core.badPlatforms`.

So these two are coupled: if this one lands before #524621, static Linux libpcap builds will start failing. Suggest either:
- merging #524621 first (or noting the dependency so a committer batches them), or
- mentioning the ordering in the PR body so it isn't merged in isolation.

Once #524621 is in, `availableOn` will correctly return `false` on static and this becomes a clean default. Did you confirm a `pkgsStatic.libpcap` eval/build with both PRs applied? That'd be the proof that closes the loop.
