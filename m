From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ada: add simdutf as build input
Date: Sat, 24 Jan 2026 00:11:41 +0000
Message-ID: <482746.rc2723236840@nixpkgs.nixlore.dev>
In-Reply-To: <482746.rc2723144924@nixpkgs.nixlore.dev>
References: <482746@nixpkgs.nixlore.dev> <482746.rc2723144924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482746#discussion_r2723236840
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/ada/package.nix b/pkgs/by-name/ad/ada/package.nix
> @@ -2,28 +2,66 @@
> [...]
>  
>    cmakeFlags = [
>      # uses CPM that requires network access
>      (lib.cmakeBool "ADA_TOOLS" false)
> -    (lib.cmakeBool "ADA_TESTING" false)
> +    (lib.cmakeBool "ADA_TESTING" finalAttrs.doCheck)
> +    (lib.cmakeBool "ADA_USE_SIMDUTF" true)
> +    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)

Without it, I'm getting:

```
CMake Error at /nix/store/3m9pbzqgkm0zijfjjvksh8glz2r95dvi-cmake-4.1.2/share/cmake-4.1/Modules/ExternalProject/shared_internal_commands.cmake:928 (message):
  error: could not find git for clone of simdjson-populate
Call Stack (most recent call first):
  /nix/store/3m9pbzqgkm0zijfjjvksh8glz2r95dvi-cmake-4.1.2/share/cmake-4.1/Modules/ExternalProject.cmake:3080 (_ep_add_download_command)
  CMakeLists.txt:29 (ExternalProject_Add)
```
