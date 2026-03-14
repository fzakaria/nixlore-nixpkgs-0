From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-cmake: 4.2.0 -> 5.0.0, gz-utils: 3.1.1 -> 4.0.0
Date: Sat, 14 Mar 2026 07:04:42 +0000
Message-ID: <467775.rc2934851630@nixpkgs.nixlore.dev>
In-Reply-To: <467775.rc2933888362@nixpkgs.nixlore.dev>
References: <467775@nixpkgs.nixlore.dev> <467775.rc2933888362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467775#discussion_r2934851630
X-GitHub-Login: Guelakais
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

Your Idea produces the following:
```sh
error: Cannot build '/nix/store/rvnlrjwm83arbwq3007sfmb07yg66acc-gz-cmake-5.0.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/m49fn9a3lnd8sc8n5nga4qwcsk09p4ip-gz-cmake-5.0.0
       Last 25 log lines:
       > to the PKG_CONFIG_PATH environment variable
       > No package 'gz-c_child_private' found
       > oops
       >
       > Expect gz-c_child_private to not require gz-c_no_deps
       > Package gz-c_child_private was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `gz-c_child_private.pc'
       > to the PKG_CONFIG_PATH environment variable
       > No package 'gz-c_child_private' found
       > Package gz-c_child_private was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `gz-c_child_private.pc'
       > to the PKG_CONFIG_PATH environment variable
       > No package 'gz-c_child_private' found
       >
       > Could not detect all gz-c_nodep requirements correctly
       >
       >
       > 98% tests passed, 1 tests failed out of 44
       >
       > Total Test time (real) =   0.13 sec
       >
       > The following tests FAILED:
       >          44 - c_child_requires_c_nodep (Failed)
       > Errors while running CTest
       > make: *** [Makefile:71: test] Error 8
       For full logs, run:
         nix log /nix/store/rvnlrjwm83arbwq3007sfmb07yg66acc-gz-cmake-5.0.0.drv
```
I don’t understand why you wouldn’t try something like that out first before suggesting it to someone else.
