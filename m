From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: always create the spirv2dxil output
Date: Sun, 01 Nov 2026 14:03:16 +0000
Message-ID: <581769.rc4435950212@nixpkgs.nixlore.dev>
In-Reply-To: <581769.patch.af6e924be4dc@nixpkgs.nixlore.dev>
References: <581769@nixpkgs.nixlore.dev> <581769.patch.af6e924be4dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581769#discussion_r4435950212
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -357,6 +357,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      moveToOutput bin/spirv2dxil $spirv2dxil
>      moveToOutput "lib/libspirv_to_dxil*" $spirv2dxil
> +    mkdir -p $spirv2dxil

This should probably logically go _before_ the `moveToOutput`?
