From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _010editor: 15.0.2 -> 16.0
Date: Thu, 14 Aug 2025 21:25:24 +0000
Message-ID: <433455.rc2277751538@nixpkgs.nixlore.dev>
In-Reply-To: <433455.patch.e2881bf54c92@nixpkgs.nixlore.dev>
References: <433455@nixpkgs.nixlore.dev> <433455.patch.e2881bf54c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433455#discussion_r2277751538
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -55,13 +56,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>          makeWrapper $out/opt/010editor $out/bin/010editor \
> -          --unset QT_PLUGIN_PATH
> -
> -        # Copy the icon and generated desktop file
> +          --unset QT_PLUGIN_PATH \
> +          --set TMPDIR /tmp \
> +          --set QT_QPA_PLATFORM xcb \
> +          --prefix LD_LIBRARY_PATH : ${qt5.qtbase}/lib

I think `TMPDIR` is already `/tmp` by default and things seems to work fine without `LD_LIBRARY_PATH`

```suggestion
          --set QT_QPA_PLATFORM xcb
```
