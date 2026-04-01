From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Wed, 01 Apr 2026 15:40:38 +0000
Message-ID: <504524.rc3022935603@nixpkgs.nixlore.dev>
In-Reply-To: <504524.rc3022849249@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev> <504524.rc3022849249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#discussion_r3022935603
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbase91/package.nix b/pkgs/by-name/li/libbase91/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    clang -O2 -fPIC -shared -o libbase91.so base91.c
> +    clang -O2 -c base91.c -o base91.o
> +    llvm-ar crs libbase91.a base91.o
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/lib $out/include
> +    cp libbase91.so libbase91.a $out/lib/

Fixed: `buildPhase` and `installPhase` now use `stdenv.hostPlatform.isDarwin` to select `-dynamiclib`/`.dylib` on Darwin and `-shared`/`.so` on Linux.
