From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Mon, 05 Oct 2026 14:20:42 +0000
Message-ID: <556193.rc4185040569@nixpkgs.nixlore.dev>
In-Reply-To: <556193.rc4181129161@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev> <556193.rc4181129161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4185040569
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/metal-toolchain/default.nix b/pkgs/os-specific/darwin/metal-toolchain/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +      installPhase = ''
> +        runHook preInstall
> +
> +        mkdir -p $out/Library/Developer/Toolchains
> +        ln -s ${toolchain}/usr/bin $out/bin
> +        ln -s ${toolchain}/usr/share $out/share
> +        ln -s ${toolchain} $out/Library/Developer/Toolchains/Metal.xctoolchain

Just to be clear: my suggestion is to avoid creating a separate package altogether. Instead include the headers as a part of `metal-toolchain`.

We can also put it them in a separate output like `dev` or `cpp`.
