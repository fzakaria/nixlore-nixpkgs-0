From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sun, 07 Sep 2025 01:48:07 +0000
Message-ID: <432526.rc2328437242@nixpkgs.nixlore.dev>
In-Reply-To: <432526@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r2328437242
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -26,29 +27,30 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postPatch = ''
>      patchShebangs examples/test_c_child_requires_c_no_deps.bash
> -    substituteInPlace examples/CMakeLists.txt --replace-fail \
> -      "$""{CMAKE_INSTALL_LIBDIR}" "${if stdenv.hostPlatform.isDarwin then "lib" else "lib64"}"
> +    substituteInPlace examples/CMakeLists.txt \

Is there a reason we can't just set `CMAKE_INSTALL_LIBDIR`? Or, since the examples aren't even being built, maybe we can just skip this?
