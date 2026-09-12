From: "Limosine" <Limosine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.0 -> 1.9.1
Date: Sat, 12 Sep 2026 15:46:23 +0000
Message-ID: <562613.rc3996721239@nixpkgs.nixlore.dev>
In-Reply-To: <562613.rc3996670149@nixpkgs.nixlore.dev>
References: <562613@nixpkgs.nixlore.dev> <562613.rc3996670149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562613#discussion_r3996721239
X-GitHub-Login: Limosine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -11,9 +11,6 @@
>    nix-update-script,
>    testers,
>    matrix-tuwunel,
> -  # upstream tuwunel enables jemalloc by default, so we follow suit

Upstream argues that tuwunel doesn't use the 'second' jemalloc and can therefore be removed.

> RocksDB's C++ allocations reach jemalloc by symbol interposition from the unprefixed allocator the Rust build links, so it needs none of its own. A second jemalloc here would serve only the opt-in nodump allocator and malloc-stats, out of a separate heap, and tuwunel uses neither.

https://github.com/matrix-construct/tuwunel/compare/v1.9.0...v1.9.1#diff-b4b08231ad4154725ea223e7749071af5d05f5b2844f0ff1057164045dc48269
