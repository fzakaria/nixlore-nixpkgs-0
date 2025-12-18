From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: rename to jellyfin-desktop
Date: Thu, 18 Dec 2025 11:15:33 +0000
Message-ID: <470833.rc2630631736@nixpkgs.nixlore.dev>
In-Reply-To: <470833.rc2630593570@nixpkgs.nixlore.dev>
References: <470833@nixpkgs.nixlore.dev> <470833.rc2630593570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470833#discussion_r2630631736
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-desktop/default.nix b/pkgs/applications/video/jellyfin-desktop/default.nix
> @@ -4,30 +4,38 @@
> [...]
> +  patches = [
> +    ./non-fatal-unique-app.patch
> +  ];
>  
>    nativeBuildInputs = [
>      cmake
>      ninja
> +    python3

when building on Darwin I get this error without the Python Interpreter:

```nix
       > -- Performing Test HAVE_FLAG_flto - Success
       > -- Could NOT find PkgConfig (missing: PKG_CONFIG_EXECUTABLE)
       > -- Not using bundled deps
       > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
       > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
       > -- Found Threads: TRUE
       > CMake Error at /nix/store/0v5vpvwbl94qv9447jz995i4n9mx4l63-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
       >   Could NOT find PythonInterp (missing: PYTHON_EXECUTABLE)
       > Call Stack (most recent call first):
       >   /nix/store/0v5vpvwbl94qv9447jz995i4n9mx4l63-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/0v5vpvwbl94qv9447jz995i4n9mx4l63-cmake-4.1.2/share/cmake-4.1/Modules/FindPythonInterp.cmake:215 (find_package_handle_standard_args)
       >   CMakeModules/DependencyConfiguration.cmake:43 (find_package)
       >   CMakeLists.txt:56 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix-store -l /nix/store/833jl1p1ly5mvalazhhhi58igqj73dps-jellyfin-desktop-2.0.0.drv
```

I am guessing it has to do with some tests.
