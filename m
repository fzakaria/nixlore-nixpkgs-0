From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenspeed-triton: patch CMakeLists to fix build failure
Date: Thu, 06 Aug 2026 23:08:52 +0000
Message-ID: <549770.rc3732340212@nixpkgs.nixlore.dev>
In-Reply-To: <549770.patch.9e6df3560c44@nixpkgs.nixlore.dev>
References: <549770@nixpkgs.nixlore.dev> <549770.patch.9e6df3560c44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549770#discussion_r3732340212
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenspeed-triton/default.nix b/pkgs/development/python-modules/tokenspeed-triton/default.nix
> @@ -40,6 +40,14 @@ buildPythonPackage (finalAttrs: {
> [...]
> +
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail \
> +        'if(NOT TARGET Python::Module)' \
> +        'if(NOT TARGET Python::Interpreter)
> +      add_executable(Python::Interpreter ALIAS Python3::Interpreter)
> +    endif()
> +    if(NOT TARGET Python::Module)'

```suggestion
  ''
  # nanobind >= 2.13 also requires the `Python::Interpreter` target, which
  # upstream's `find_package(Python3)` -> `find_package(Python)` bridge misses:
  # https://github.com/wjakob/nanobind/pull/1351
  + ''
    substituteInPlace CMakeLists.txt \
      --replace-fail \
        "add_library(Python::Module ALIAS Python3::Module)" \
        "add_library(Python::Module ALIAS Python3::Module)
      add_executable(Python::Interpreter ALIAS Python3::Interpreter)"
```
This should work too
