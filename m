From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] tectonic{-unwrapped,}: 0.15.0 -> 0.16.9
Date: Sun, 19 Apr 2026 09:12:53 +0000
Message-ID: <509216.rc3106559572@nixpkgs.nixlore.dev>
In-Reply-To: <509216.patch.a88b601ea35f@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev> <509216.patch.a88b601ea35f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216#discussion_r3106559572
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tectonic-unwrapped/package.nix b/pkgs/by-name/te/tectonic-unwrapped/package.nix
> @@ -72,19 +51,65 @@ buildRustPackage (finalAttrs: {
> [...]
>      # Makes it possible to automatically use the V2 CLI API
>      ln -s $out/bin/tectonic $out/bin/nextonic
>    ''
> -  + lib.optionalString clangStdenv.hostPlatform.isLinux ''
> +  + lib.optionalString stdenv.hostPlatform.isLinux ''
>      substituteInPlace dist/appimage/tectonic.desktop \
>        --replace Exec=tectonic Exec=$out/bin/tectonic
>      install -D dist/appimage/tectonic.desktop -t $out/share/applications/

Should probably be `-Dm644` or `-Dm444` because `install` defaults to mode `755`.  Also, when using `-t` the trailing `/` is not needed.
