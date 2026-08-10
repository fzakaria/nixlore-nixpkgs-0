From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openziti's ziti and ziti-edge-tunnel programs
Date: Mon, 10 Aug 2026 21:25:23 +0000
Message-ID: <453502.rc3753501686@nixpkgs.nixlore.dev>
In-Reply-To: <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
References: <453502@nixpkgs.nixlore.dev> <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453502#discussion_r3753501686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziti-edge-tunnel/package.nix b/pkgs/by-name/zi/ziti-edge-tunnel/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    mkdir -p patched-cmake
> +    cp -r ${lib.getDev llhttp}/lib/cmake/llhttp patched-cmake/
> +    substituteInPlace patched-cmake/llhttp/llhttp-config.cmake \
> +      --replace 'set(_IMPORT_PREFIX "${llhttp}")' 'set(_IMPORT_PREFIX "${lib.getDev llhttp}")'
> +
> +    # Patch hardcoded paths to systemd tools
> +    substituteInPlace programs/ziti-edge-tunnel/netif_driver/linux/resolvers.h \
> +      --replace '"/usr/bin/busctl"' '"${systemd}/bin/busctl"' \

Please use --replace-fail
