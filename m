From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tilelang: init at 0.1.10
Date: Thu, 11 Jun 2026 05:58:58 +0000
Message-ID: <528303.rc3393627809@nixpkgs.nixlore.dev>
In-Reply-To: <528303.rc3387869438@nixpkgs.nixlore.dev>
References: <528303@nixpkgs.nixlore.dev> <528303.rc3387869438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528303#discussion_r3393627809
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tilelang/default.nix b/pkgs/development/python-modules/tilelang/default.nix
> @@ -0,0 +1,174 @@
> [...]
> +    lib.optionalString stdenv.hostPlatform.isLinux ''
> +      # libtvm_ffi.so
> +      addAutoPatchelfSearchPath "${apache-tvm-ffi}/${python.sitePackages}/tvm_ffi/lib"
> +      # libz3.so.4.16
> +      addAutoPatchelfSearchPath "${z3-solver.lib}/lib"
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      # @rpath/libz3.dylib

Let's keep this in the same style as the Linux part.
