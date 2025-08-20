From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angle: darwin support
Date: Wed, 20 Aug 2025 08:26:45 +0000
Message-ID: <434303.rc2287393304@nixpkgs.nixlore.dev>
In-Reply-To: <434303.rc2280792682@nixpkgs.nixlore.dev>
References: <434303@nixpkgs.nixlore.dev> <434303.rc2280792682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434303#discussion_r2287393304
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
> @@ -73,6 +92,9 @@ stdenv.mkDerivation (finalAttrs: {
>      "use_custom_libcxx=true"
>      "angle_enable_swiftshader=false"
>      "angle_enable_wgpu=false"
> +    # On darwin during linking:
> +    # clang++: error: argument unused during compilation: '-stdlib=libc++'
> +    "treat_warnings_as_errors=false"

This would be the most common method I'd say

`env.NIX_CFLAGS_COMPILE = "-Wno-unused-command-line-argument";`

Maybe best to just leave it with gn options anyway. I don't mind :slightly_smiling_face:
