From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Wed, 01 Apr 2026 15:26:00 +0000
Message-ID: <504524.rc3022849283@nixpkgs.nixlore.dev>
In-Reply-To: <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev> <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#discussion_r3022849283
X-GitHub-Login: copilot-pull-request-reviewer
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

The build phase bypasses the toolchain provided by stdenv by calling `clang`/`llvm-ar` directly. This makes cross-compilation and toolchain overrides harder. Prefer using `$CC` and `$AR` (and any relevant NIX_* flags) and drop the explicit `llvmPackages.*` inputs unless there is a specific need for clang/llvm-ar.
