From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Wed, 01 Apr 2026 15:40:40 +0000
Message-ID: <504524.rc3022935767@nixpkgs.nixlore.dev>
In-Reply-To: <504524.rc3022849283@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev> <504524.rc3022849283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#discussion_r3022935767
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbase91/package.nix b/pkgs/by-name/li/libbase91/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    llvmPackages.bintools
> +  ];
> +
> +  buildPhase = ''
> +    clang -O2 -fPIC -shared -o libbase91.so base91.c
> +    clang -O2 -c base91.c -o base91.o
> +    llvm-ar crs libbase91.a base91.o
> +  '';

Fixed: dropped `llvmPackages.clang` and `llvmPackages.bintools` from inputs; `buildPhase` now uses `$CC` and `$AR` from stdenv.
