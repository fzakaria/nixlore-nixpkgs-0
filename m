From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-cmake: 4.2.0 -> 5.0.0, gz-utils: 3.1.1 -> 4.0.0
Date: Fri, 13 Mar 2026 21:39:20 +0000
Message-ID: <467775.rc2933888362@nixpkgs.nixlore.dev>
In-Reply-To: <467775.patch.37f4d3356794@nixpkgs.nixlore.dev>
References: <467775@nixpkgs.nixlore.dev> <467775.patch.37f4d3356794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467775#discussion_r2933888362
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -21,41 +22,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    hash = "sha256-XF7oglj9Xr6F8a+6uowrY5a040yl4FZlFfW/Y0BJwOs=";
>    };
>  
>    postPatch = ''
>      patchShebangs examples/test_c_child_requires_c_no_deps.bash
> -    substituteInPlace examples/CMakeLists.txt --replace-fail \
> -      "$""{CMAKE_INSTALL_LIBDIR}" "${if stdenv.hostPlatform.isDarwin then "lib" else "lib64"}"
> +    substituteInPlace examples/CMakeLists.txt \

Are the examples required for building or testing? If not, don't bother patching them. (If they're used in testing, I'd disable the specific tests instead.)
