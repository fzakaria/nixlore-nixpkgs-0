From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resvg: split output
Date: Tue, 08 Dec 2026 09:57:10 +0000
Message-ID: <598660.rc4838946586@nixpkgs.nixlore.dev>
In-Reply-To: <598660.rc4838558548@nixpkgs.nixlore.dev>
References: <598660@nixpkgs.nixlore.dev> <598660.rc4838558548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598660#discussion_r4838946586
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuzzel/package.nix b/pkgs/by-name/fu/fuzzel/package.nix
> @@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional enableCairo cairo
>    ++ lib.optional pngSupport libpng
>    ++ lib.optional (svgSupport && svgBackend == "librsvg") librsvg
> -  ++ lib.optional (svgSupport && svgBackend == "resvg") resvg;
> +  ++ lib.optional (svgSupport && svgBackend == "resvg") resvg.dev;

`fuzzel` doesnt need the binaries in `$out` so this should decrease the size of the final drv I think?
