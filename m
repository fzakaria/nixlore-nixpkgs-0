From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Mon, 05 Oct 2026 13:31:37 +0000
Message-ID: <556193.rc4184538504@nixpkgs.nixlore.dev>
In-Reply-To: <556193.rc4181129161@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev> <556193.rc4181129161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4184538504
X-GitHub-Login: maxbrunet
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

> I can see a version mismatch between `metal-toolchain` and `metal-cpp` causing some headaches.

Yeah, it would feel a bit forced. But if you want I can open a PR just for `metal-cpp` so we can review that separately
