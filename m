From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Wed, 24 Sep 2025 03:47:16 +0000
Message-ID: <445120.rc2374046391@nixpkgs.nixlore.dev>
In-Reply-To: <445120.patch.159c2cb8941f@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev> <445120.patch.159c2cb8941f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2374046391
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idris2/unwrapped.nix b/pkgs/by-name/id/idris2/unwrapped.nix
> @@ -0,0 +1,144 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    # Remove existing idris2 wrapper that sets incorrect LD_LIBRARY_PATH
> +    rm $out/bin/idris2
> +
> +    # The only thing we need from idris2_app is the actual binary
> +    mv $out/bin/idris2_app/idris2${extensions.sharedLibrary} $out/bin/idris2

I would never have expected someone to guess this but I also didn't think to mention it when I commented on the file extension of the support shared library: This is `idris2.so` even on Darwin systems. The shared C library built with standard C tooling is `dylib`, but Chez Scheme still outputs an `so` file extension.
