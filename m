From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Mon, 09 Nov 2026 06:09:41 +0000
Message-ID: <574874.rc4509911132@nixpkgs.nixlore.dev>
In-Reply-To: <574874.rc4434778926@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.rc4434778926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4509911132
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

> I'd still prefer to keep the CEF locale packs, though. I can't prove it is needed but the size difference isn't huge.

How about we remove it, and if it turns out to be needed, we re-add it? the extra closure size isn't worth it for something we're not sure about, IMO.
