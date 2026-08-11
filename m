From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openziti's ziti and ziti-edge-tunnel programs
Date: Tue, 11 Aug 2026 09:45:38 +0000
Message-ID: <453502.rc3756853735@nixpkgs.nixlore.dev>
In-Reply-To: <453502.rc3753499635@nixpkgs.nixlore.dev>
References: <453502@nixpkgs.nixlore.dev> <453502.rc3753499635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453502#discussion_r3756853735
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziti-edge-tunnel/package.nix b/pkgs/by-name/zi/ziti-edge-tunnel/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    # Workaround for broken llhttp package
> +    mkdir -p patched-cmake
> +    cp -r ${lib.getDev llhttp}/lib/cmake/llhttp patched-cmake/
> +    substituteInPlace patched-cmake/llhttp/llhttp-config.cmake \
> +      --replace 'set(_IMPORT_PREFIX "${llhttp}")' 'set(_IMPORT_PREFIX "${lib.getDev llhttp}")'

Seems like it's been failing, `--replace-fail` caught that. I removed it and it seems to build/run fine.
