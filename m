From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayvr: Fix OpenVR compatibility
Date: Mon, 07 Sep 2026 07:15:06 +0000
Message-ID: <560690.rc3947368578@nixpkgs.nixlore.dev>
In-Reply-To: <560690.patch.99d9a4d6cd0a@nixpkgs.nixlore.dev>
References: <560690@nixpkgs.nixlore.dev> <560690.patch.99d9a4d6cd0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560690#discussion_r3947368578
X-GitHub-Login: Scrumplex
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

If you take a look below at `preFixup`, you can see that dependencies are linked there using --add-needed. Perhaps you can add the missing sonames there and let autoPatchelfHook handle the rest
