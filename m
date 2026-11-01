From: "Kasifrasi" <Kasifrasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Sun, 01 Nov 2026 17:22:18 +0000
Message-ID: <574874.rc4436616442@nixpkgs.nixlore.dev>
In-Reply-To: <574874.rc4434778926@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.rc4434778926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4436616442
X-GitHub-Login: Kasifrasi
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

>IMO, pointing users to resources is a good thing, that's why I'd have preferred we kept the link to the request settings at least.

>> and there was an improvement for slow connections

>> I think the problem isn’t that big of a deal anymore. If you’ve still encountered the problem since we switched, that’s another matter.

>Cool. How about we remove the whole workaround and see, then?

I have removed the workaround and tested a fresh dependency download on my machine without any issues.

>This results in a bigger closure (839.29 MiB), whereas the one I suggested from [graphite](https://github.com/NixOS/nixpkgs/blob/3fbbacc06fdc4dce74685a7dd636027a605eec91/pkgs/by-name/gr/graphite/package.nix#L72-L84) is smaller (610.57 MiB).

>In this case, I prefer we just stick with what works best and go with the smaller closure.

You're are right. The difference is substantial. 
I'd still prefer to keep the CEF locale packs, though. I can't prove it is needed but the size difference isn't huge.
