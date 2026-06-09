From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-lua: migrate to by-name
Date: Tue, 09 Jun 2026 16:32:33 +0000
Message-ID: <529962.rc3382278082@nixpkgs.nixlore.dev>
In-Reply-To: <529962.rc3382149800@nixpkgs.nixlore.dev>
References: <529962@nixpkgs.nixlore.dev> <529962.rc3382149800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529962#discussion_r3382278082
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-lua/package.nix b/pkgs/by-name/fc/fcitx5-lua/package.nix
> @@ -6,17 +6,25 @@
> [...]
> +  lua5_3,
>    gettext,
>  }:
> -stdenv.mkDerivation rec {
> +
> +let
> +  lua = lua5_3;
> +in

-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/4kjip2a1jvs0gfvmxf5gm0l1c5lyshff-fcitx5-lua-5.0.16.drv' failed with exit code 1;
       last 25 log lines:
       > -- The C compiler identification is GNU 15.2.0
       > -- The CXX compiler identification is GNU 15.2.0
       > -- Detecting C compiler ABI info
       > -- Detecting C compiler ABI info - done
       > -- Check for working C compiler: /nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/gcc - skipped
       > -- Detecting C compile features
       > -- Detecting C compile features - done
       > -- Detecting CXX compiler ABI info
       > -- Detecting CXX compiler ABI info - done
       > -- Check for working CXX compiler: /nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/g++ - skipped
       > -- Detecting CXX compile features
       > -- Detecting CXX compile features - done
       > -- Found PkgConfig: /nix/store/1m05k7xgfnw6jc21xxk5681ni3ar97wf-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
       > -- Checking for module 'lua>=5.3'
       > --   Requested 'lua >= 5.3' but version of Lua is 5.2.4
       > CMake Error at /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
       >   Could NOT find Lua (missing: LUA_INCLUDE_DIR) (Required is at least version
       >   "5.3")
       > Call Stack (most recent call first):
       >   /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindLua.cmake:271 (find_package_handle_standard_args)
       >   CMakeLists.txt:32 (find_package)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
               nix log /nix/store/4kjip2a1jvs0gfvmxf5gm0l1c5lyshff-fcitx5-lua-5.0.16.drv
