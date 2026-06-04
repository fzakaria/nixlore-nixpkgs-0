From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Thu, 04 Jun 2026 15:28:32 +0000
Message-ID: <511524.c4623625686@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4623625686
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to micromanage you too much, but I think `xz -9` is almost always the wrong compute-space tradeoff. I was going to suggest using the same compression level Hydra normally uses, which essentially means not running xz ourselves. I think is a better approach than `xz -9`.

If we really want to compress it ourselves, I think letting leangz use zstd compression on individual files is a good compromise: The ltars add up to 348MiB in this case; the full directory (including the internally-zstd-compressed ltars) is 759MiB uncompressed, but compresses to 374MiB with `xz` (and 373MiB with `xz -9`), and there's the nice advantage that files will be deduplicated between mathlib__archive and mathlib for people with store optimization on, which is my case, so the overhead for people that don't obsessively garbage-collect is almost the same as the `xz -9` approach. With this approach, we'd also be shipping Mathlib (source + oleans) over the wire in the same way upstream does.

I experimented with it at https://github.com/collares/nixpkgs/tree/pr-lean-429-1, but my approach sucks a bit because it runs leantar sequentially, which is very noticeable when it is doing compression. It is still faster than `xz -9`, I believe, but some `xargs -n 1 -P $NIX_BUILD_CORES` magic should make it run in parallel. 

Edit: I think I made a mistake by removing `.hash` files, since the ltar command does not seem to be decompressing them. The upstream-generated ltars generate .hash files when decompressed, though.
