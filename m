From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenspeed-triton: patch CMakeLists to fix build failure
Date: Fri, 07 Aug 2026 07:53:41 +0000
Message-ID: <549770.rc3734279371@nixpkgs.nixlore.dev>
In-Reply-To: <549770.patch.9e6df3560c44@nixpkgs.nixlore.dev>
References: <549770@nixpkgs.nixlore.dev> <549770.patch.9e6df3560c44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549770#discussion_r3734279371
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenspeed-triton/default.nix b/pkgs/development/python-modules/tokenspeed-triton/default.nix
> @@ -40,6 +40,20 @@ buildPythonPackage (finalAttrs: {
> [...]
> +  + ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail \
> +        'if(NOT TARGET Python::Module)' \
> +        'if(NOT TARGET Python::Interpreter)
> +      add_executable(Python::Interpreter ALIAS Python3::Interpreter)
> +    endif()
> +    if(NOT TARGET Python::Module)'

Are those still necessary?
