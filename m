From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscan: init at 0.2.0
Date: Mon, 29 Sep 2025 04:28:48 +0000
Message-ID: <447054.r3277831310@nixpkgs.nixlore.dev>
In-Reply-To: <447054@nixpkgs.nixlore.dev>
References: <447054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447054#pullrequestreview-3277831310
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would actually add a postpatch phase that changes 
https://github.com/h2337/ghostscan/blob/96a8775fac88beae780eb16eafbf405910bb0924/Cargo.toml#L12

To use the [novendor](https://github.com/libbpf/libbpf-sys/blob/c17ec073c3d2f5e0f9a61562c0d3de4bfdc98a26/Cargo.toml#L44) feature so that it can use Nixpkgs-provided dynamic libraries.

This will:
1. Reduce the size of the built package
2. Remove duplicated dynamic libraries that Nixpkgs builds
3. Updates with security patches of the libraries
