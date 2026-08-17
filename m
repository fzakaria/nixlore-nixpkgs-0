From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: 4.4.2 -> 5.0.0-beta.4
Date: Mon, 17 Aug 2026 16:21:50 +0000
Message-ID: <549738.rc3797177080@nixpkgs.nixlore.dev>
In-Reply-To: <549738.patch.0e0187b7784b@nixpkgs.nixlore.dev>
References: <549738@nixpkgs.nixlore.dev> <549738.patch.0e0187b7784b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549738#discussion_r3797177080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
> @@ -1,142 +1,208 @@
> [...]
> +      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_BZIP2" "/build/bzip2-src")
> +      (lib.cmakeFeature "BZIP2_SOURCE_DIR" "/build/bzip2-src")
> +      (lib.cmakeFeature "CPACK_GENERATOR" "DEB")
> +      (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
> +      # hack to point sourcepp's includes correctly (1/2)
> +      (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-I/build/include")
> +    ]
> +    ++ lib.optional enableLto (lib.cmakeBool "VPKEDIT_USE_LTO" true);

In addition to the comment above: we probably want to use our src's here instead.
