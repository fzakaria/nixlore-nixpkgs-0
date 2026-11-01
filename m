From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Sun, 01 Nov 2026 07:34:50 +0000
Message-ID: <574874.rc4434778926@nixpkgs.nixlore.dev>
In-Reply-To: <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4434778926
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -92,68 +70,144 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +        mv ./Resources/* $out/
> +        mv ./include $out/
>  
> -    buildPhase = ''
> -      pnpm build
> -    '';
> +        ${xz}/bin/xz -9 -e -c ./CREDITS.html > "$out/CREDITS.html.xz"
> +      '';

This results in a bigger closure (839.29 MiB), whereas the one I suggested from [graphite](https://github.com/NixOS/nixpkgs/blob/3fbbacc06fdc4dce74685a7dd636027a605eec91/pkgs/by-name/gr/graphite/package.nix#L72-L84) is smaller (610.57 MiB).

In this case, I prefer we just stick with what works best and go with the smaller closure.
