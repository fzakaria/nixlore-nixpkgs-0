From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymapper: add darwin support
Date: Sat, 18 Jul 2026 20:06:11 +0000
Message-ID: <534688.rc3609103531@nixpkgs.nixlore.dev>
In-Reply-To: <534688.patch.5ff04120cefa@nixpkgs.nixlore.dev>
References: <534688@nixpkgs.nixlore.dev> <534688.patch.5ff04120cefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534688#discussion_r3609103531
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keymapper/package.nix b/pkgs/by-name/ke/keymapper/package.nix
> @@ -13,23 +13,49 @@
> [...]
> +  # and wrap the dead code in if(FALSE).
> +  # The launchd script references hardcoded system paths for the Karabiner
> +  # driver daemon; point them at the nix store instead.
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail '  include(FetchContent)' '  include_directories(${asio_1_32_0}/include)' \
> +      --replace-fail '  FetchContent_Declare(asio' $'  if(FALSE)\n  FetchContent_Declare(asio' \
> +      --replace-fail '  include_directories(''${asio_SOURCE_DIR}/asio/include)' '  endif()'

This seems very weird: we are substituting `include(...)` with `include_directories(...)` and then `include_directories(...)` with `endif()`. Wouldn't it make more sense to patch `include_directories` with `include_directories`?
