From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux kernel: zram / zswap module should default to upstream default algorithm
Date: Mon, 16 Mar 2026 07:01:56 +0000
Message-ID: <499759.c4065533590@nixpkgs.nixlore.dev>
In-Reply-To: <499759@nixpkgs.nixlore.dev>
References: <499759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499759#issuecomment-4065533590
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, now we're actually getting somewhere. This should have been linked the first time you asked the question. That is very old data though, and it does not consider the performance gain from actually swapping less. 

Here's some more recent data from the postmarketOS folks: https://gitlab.postmarketos.org/postmarketOS/pmaports/-/issues/4252. zstd does indeed provide better compression at the cost of performance, and the lz* variants are all too close together to realistically tell apart.

The question now is, do we actually want more compression or better performance by default - I think compression is preferable here, especially for zswap, as it tends to be backed by slower persistent storage, but I don't have exact data to back that up.

We can also try something fancy, like using one of the lz* algorithms for the hot set with background zstd recompression, like [zram-generator does by default](https://github.com/systemd/zram-generator/blob/7855941d1a06257075e7f5a268b1f7bb702d5466/zram-generator.conf.example#L44), but I would really want to see performance numbers before doing that.
