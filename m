From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux kernel: zram / zswap module should default to upstream default algorithm
Date: Mon, 16 Mar 2026 06:43:24 +0000
Message-ID: <499759.c4065441328@nixpkgs.nixlore.dev>
In-Reply-To: <499759@nixpkgs.nixlore.dev>
References: <499759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499759#issuecomment-4065441328
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree this is a guideline rather than a rule, and I don't mean that nixpkgs must always mirror upstream `defconfig` or avoid all kernel-level policy.

My point is narrower: when a change affects a **runtime performance default**, and NixOS can already express that policy in userspace, I think there should either be a clear reason to diverge from upstream or some documented rationale for doing so.

I also think there is an important distinction between enabling support for a feature in the kernel and changing that feature's default runtime behavior. In this case, my concern is with the latter.

I'm not suggesting that nixpkgs cannot be opinionated here; I'm mainly trying to understand why this particular runtime policy was set in kernel config, and where that rationale is documented.

I may be missing context, but after reviewing the earlier issue/PR discussion I still could not find rationale for these specific default changes.

From what I could see, most of the discussion around issue #301536 and PR #302300 focused on module compression, firmware compression, image-builder compatibility, and size tradeoffs. I did not find discussion, benchmarks, or documentation specifically addressing the change to the zram/zswap runtime default compressors themselves.

**Question 1**

Was there prior discussion, benchmarking, or other rationale for changing `ZRAM_DEF_COMP_ZSTD` and `ZSWAP_COMPRESSOR_DEFAULT_ZSTD` specifically? If so, could you point me to it?

**Question 2**

More generally, is the expectation that runtime policy like this should live in kernel configuration rather than in userspace modules?

NixOS already exposes a userspace configuration for zram via:

```
zramSwap.algorithm
```

That is the part I am mainly trying to understand.
