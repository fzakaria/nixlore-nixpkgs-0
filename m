From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: darwin support
Date: Sun, 24 Aug 2025 10:16:56 +0000
Message-ID: <436418.rc2296601206@nixpkgs.nixlore.dev>
In-Reply-To: <436418.patch.b6ad8f074f5c@nixpkgs.nixlore.dev>
References: <436418@nixpkgs.nixlore.dev> <436418.patch.b6ad8f074f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436418#discussion_r2296601206
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audacious-plugins/package.nix b/pkgs/by-name/au/audacious-plugins/package.nix
> @@ -113,6 +115,8 @@ stdenv.mkDerivation rec {
>      ln -s ${vgmstream.audacious}/lib/audacious/Input/* $out/lib/audacious/Input
>    '';
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalAttrs stdenv.hostPlatform.isDarwin "-F${qt6.qtbase}/lib -iframework ${qt6.qtbase}/lib -F${qt6.qtmultimedia}/lib -iframework ${qt6.qtmultimedia}/lib";

```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-F${qt6.qtbase}/lib -iframework ${qt6.qtbase}/lib -F${qt6.qtmultimedia}/lib -iframework ${qt6.qtmultimedia}/lib";
```
