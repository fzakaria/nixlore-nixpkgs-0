From: "HyloArch" <HyloArch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: add darwin support
Date: Thu, 19 Feb 2026 00:12:20 +0000
Message-ID: <469953.rc2825036540@nixpkgs.nixlore.dev>
In-Reply-To: <469953.rc2807323504@nixpkgs.nixlore.dev>
References: <469953@nixpkgs.nixlore.dev> <469953.rc2807323504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469953#discussion_r2825036540
X-GitHub-Login: HyloArch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -161,7 +172,17 @@ buildDotnetModule (finalAttrs: {
>  
>    postFixup = ''
>      mv $out/bin/PixiEditor.Desktop $out/bin/pixieditor
> -  '';
> +  ''
> +  + (lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p $out/Applications/PixiEditor.app/Contents/MacOS

Never heard of `makeDarwinBundle` before! That makes things a lot easier. Hope I've got that implemented properly, but it seems to work on my end.
