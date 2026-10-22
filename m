From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kime: 3.1.1 -> 3.2.0
Date: Thu, 22 Oct 2026 14:39:06 +0000
Message-ID: <566861.rc4349704164@nixpkgs.nixlore.dev>
In-Reply-To: <566861.patch.a83d8ea2dfc0@nixpkgs.nixlore.dev>
References: <566861@nixpkgs.nixlore.dev> <566861.patch.a83d8ea2dfc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566861#discussion_r4349704164
X-GitHub-Login: pbsds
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

cc @NixOS/rust i cannot find a single mention of this variable in the tree, perhaps this should be set in the setup hook?
