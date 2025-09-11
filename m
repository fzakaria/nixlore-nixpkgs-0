From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] zig: replace generated dependencies with fixed-output derivations
Date: Thu, 11 Sep 2025 04:35:26 +0000
Message-ID: <438523.c3277434895@nixpkgs.nixlore.dev>
In-Reply-To: <438523@nixpkgs.nixlore.dev>
References: <438523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438523#issuecomment-3277434895
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that is part of why I left this PR in draft mode was to figure out if this was the case or not.

The way that the Zig package manager works is that packages are addressed by their hash, and their hash only. However, this hash has been changing from version to version. However, since the Zig build system itself has also been evolving from version to version, and since many packages are tied to a specific Zig version because of it, I thought that using the package manager in this manner was appropriate.

I do not forsee the Zig package manager changing this architecture for specifying dependencies, but if preferred, I can make a minimal fetcher implementation in Python or some other language, a la `fetchCargoVendor`, where the FOD is bit-for-bit stable output fetched with `nix-prefetch-git` + downloading tarballs, and the actual package cache directory is based on the FOD. I'll do some experimenting with this, it should be a fairly trivial fetcher that mostly replicates the Zig/`zon2nix` way of fetching packages and linking them into a single derivation, addressed by the hash of the package.
