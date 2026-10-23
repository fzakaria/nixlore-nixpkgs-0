From: "dfdgsdfg" <dfdgsdfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kime: 3.1.1 -> 3.2.0
Date: Fri, 23 Oct 2026 02:29:59 +0000
Message-ID: <566861.rc4355527621@nixpkgs.nixlore.dev>
In-Reply-To: <566861.rc4349704164@nixpkgs.nixlore.dev>
References: <566861@nixpkgs.nixlore.dev> <566861.rc4349704164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566861#discussion_r4355527621
X-GitHub-Login: dfdgsdfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
> @@ -25,73 +34,92 @@
> [...]
> +  preConfigure = lib.optionalString (withQt5 && withQt6) ''
> +    export PATH="${qt6.qtbase}/bin:$PATH"
> +    export NIX_LDFLAGS="''${NIX_LDFLAGS:-} -rpath ${lib.getLib qt6.qtbase}/lib"
> +    export PKG_CONFIG_PATH="${qt6.qtbase}/lib/pkgconfig''${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
> +  '';
> +
> +  preBuild = ''
> +    export CARGO_BUILD_JOBS="$NIX_BUILD_CORES"

Meson invokes cargo directly here, so the `-j "$NIX_BUILD_CORES"` that `cargoBuildHook`/`cargoCheckHook` pass never applies, and cargo would otherwise default to all host CPUs. Agreed that `cargoSetupHook` is the better place: #577631 exports `CARGO_BUILD_JOBS` there (against staging, since it rebuilds every user of the hook) and drops the kime override.
