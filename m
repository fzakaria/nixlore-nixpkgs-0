From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayvr: Fix OpenVR compatibility
Date: Sat, 12 Sep 2026 12:51:09 +0000
Message-ID: <560690.rc3996244304@nixpkgs.nixlore.dev>
In-Reply-To: <560690.rc3947368578@nixpkgs.nixlore.dev>
References: <560690@nixpkgs.nixlore.dev> <560690.rc3947368578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560690#discussion_r3996244304
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
> @@ -103,8 +111,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      install -D wayvr/wayvr.svg -t $out/share/icons/hicolor/scalable/apps
> -
>      rm $out/bin/prost_build
> +
> +    # This really is not optimal but wayvr will complain about missing libraries and refuse to start with --openvr.
> +    # steam-run *should* provide most of these libraries but for some whatever reason it doesnt, this is a workaround for now.
> +    wrapProgram $out/bin/wayvr \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}

wayvr opens steams `vrclient.so` at runtime, these dependencies are not directly used by wayvr itself, `steam-run` could be used but it doesnt include these dependencies so wayvr fails.

Editing `runtimeDependencies` doesnt work as for some reason i think `vrclient.so` doesnt like `RPATH` and requires `LD_LIBRARY_PATH` (After looking around and stracing things i am fairly sure this is whats happening)

I dont think adding extra dependencies to `steam-run` would be ideal as only a tiny subset of users running steam are also using SteamVR + wayvr
