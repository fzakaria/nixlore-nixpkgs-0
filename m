From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix darwin build
Date: Wed, 18 Feb 2026 03:18:37 +0000
Message-ID: <438033.rc2820141595@nixpkgs.nixlore.dev>
In-Reply-To: <438033.rc2818787247@nixpkgs.nixlore.dev>
References: <438033@nixpkgs.nixlore.dev> <438033.rc2818787247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438033#discussion_r2820141595
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -212,19 +253,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    makeWrapper "$out/Applications/Signal.app/Contents/MacOS/Signal" "$out/bin/signal-desktop" \
> +      --add-flags ${lib.escapeShellArg commandLineArgs}
> +  ''
> +  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
>      mkdir -p $out/share/
> -    cp -r dist/*-unpacked/resources $out/share/signal-desktop
> +    mkdir -p $out/share/signal-desktop
> +    cp -r dist/*-unpacked/resources/* $out/share/signal-desktop

unintentional
