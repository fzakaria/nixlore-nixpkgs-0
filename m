From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: `aarch64-darwin` support
Date: Sun, 10 May 2026 22:49:14 +0000
Message-ID: <512119.rc3215650352@nixpkgs.nixlore.dev>
In-Reply-To: <512119.patch.ea534feb111b@nixpkgs.nixlore.dev>
References: <512119@nixpkgs.nixlore.dev> <512119.patch.ea534feb111b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512119#discussion_r3215650352
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
> @@ -123,6 +133,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (cmakeBool "ENABLE_SYSTEM_SNAPPY" true)
>      (cmakeBool "ENABLE_SYSTEM_TBB" true)
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # dlopen fails without all that.
> +    "-DCMAKE_MACOSX_RPATH=ON"
> +    "-DCMAKE_INSTALL_NAME_DIR=@rpath"
> +    "-DCMAKE_INSTALL_RPATH=@loader_path;@loader_path/../runtime/lib/arm64/Release"

this line seems `aarch64-darwin` only, please gate that accordingly
