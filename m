From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: fix pkgsCross.riscv64.mongodb build
Date: Fri, 03 Oct 2025 23:49:14 +0000
Message-ID: <430577.rc2403587671@nixpkgs.nixlore.dev>
In-Reply-To: <430577.patch.dc0f4cb25f54@nixpkgs.nixlore.dev>
References: <430577@nixpkgs.nixlore.dev> <430577.patch.dc0f4cb25f54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430577#discussion_r2403587671
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/7.0.nix b/pkgs/servers/nosql/mongodb/7.0.nix
> @@ -35,7 +36,31 @@ buildMongoDB {
> [...]
> +    # A large amount of riscv devices don't have `ZiHintPause` extension
> +    # using hardcoded `.4byte 0x100000F` instruction might work
> +    # but it's more reliable to just disable it
> +    ./mongodb-riscv.patch
> +
> +    # riscv64 platform config headers not included in the mongodb source
> +    # as it's not an officially supported platform
> +    # Considering this config can only be generated on a riscv64 machine,

Or could this be generated under qemu-user (stdenv.hostPlatform.emulator)?
