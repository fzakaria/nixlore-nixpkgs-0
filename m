From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Sun, 18 Oct 2026 18:03:54 +0000
Message-ID: <538226.rc4308101012@nixpkgs.nixlore.dev>
In-Reply-To: <538226.rc4308047819@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev> <538226.rc4308047819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#discussion_r4308101012
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +    pkg-config
> +    bun
> +    nodejs
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "DISTRO_NIX" true)
> +    (lib.cmakeBool "MILLENNIUM_BUILD_TESTS" false)

I think that was part of the package in the upstream repo, so it got included here. Removing it, the build fails with 

```
CMake Warning at /nix/store/jcvvpih1046akxcwh9hdiak5q24jqcf0-cmake-4.4.3/share/cmake-4.4/Modules/FetchContent.cmake:2126 (m>
  FETCHCONTENT_FULLY_DISCONNECTED is set to true, which requires the source
  directory for dependency Catch2 to already be populated.  This generally
  means it must not be set to true the first time CMake is run in a build
  directory.  The following source directory should already be populated, but
  it doesn't exist:

    /build/source/deps/catch2

  Policy CMP0170 controls enforcement of this requirement.
Call Stack (most recent call first):
  /nix/store/jcvvpih1046akxcwh9hdiak5q24jqcf0-cmake-4.4.3/share/cmake-4.4/Modules/FetchContent.cmake:2401 (__FetchContent_P>
  tests/CMakeLists.txt:14 (FetchContent_MakeAvailable)


CMake Error at tests/cpp/CMakeLists.txt:18 (include):
  include could not find requested file:

    Catch


CMake Error at tests/cpp/CMakeLists.txt:19 (catch_discover_tests):
  Unknown CMake command "catch_discover_tests".
```
