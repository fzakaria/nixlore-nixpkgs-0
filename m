From: "evysgarden" <evysgarden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3-image: 3.2.6 -> 3.4.0, fix compilation with stb
Date: Fri, 23 Jan 2026 11:40:41 +0000
Message-ID: <482633.c3789858197@nixpkgs.nixlore.dev>
In-Reply-To: <482633@nixpkgs.nixlore.dev>
References: <482633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482633#issuecomment-3789858197
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is not building anymore with the following log from cmake:
```
> CMake Error at /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
>   Could NOT find PNG (missing: PNG_LIBRARY PNG_PNG_INCLUDE_DIR)
> Call Stack (most recent call first):
>   /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
>   /nix/store/lxkvigfj5xy6w2bs7h4xwr3d7wb7piqb-cmake-4.1.2/share/cmake-4.1/Modules/FindPNG.cmake:193 (find_package_handle_standard_args)
>   CMakeLists.txt:877 (find_package)
 ```

Setting `SDLIMAGE_PNG_LIBPNG` to `false` fixes compilation but disables `apng` support. I'm not quite sure why this is happening.

Will look at it later, gotta eat now. Feel free to look into it.
