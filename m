From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: 0-unstable-2024-02-02 -> 0-unstable-2024-12-15
Date: Tue, 11 Aug 2026 19:44:28 +0000
Message-ID: <549380.rc3761173144@nixpkgs.nixlore.dev>
In-Reply-To: <549380.patch.e8fe92da9420@nixpkgs.nixlore.dev>
References: <549380@nixpkgs.nixlore.dev> <549380.patch.e8fe92da9420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549380#discussion_r3761173144
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipfetch/package.nix b/pkgs/by-name/ip/ipfetch/package.nix
> @@ -9,31 +9,30 @@
> [...]
> -    cp -r flags $out/usr/share/ipfetch/
> -    cp ipfetch $out/bin/ipfetch
> +    mkdir -p $out/share/ipfetch/
> +    cp -r flags $out/share/ipfetch/
> +    cp ipfetch-wget $out/bin/ipfetch
>      wrapProgram $out/bin/ipfetch --prefix PATH : ${
>        lib.makeBinPath [
>          bash

Actually we don't need bash in here because it's provided by stdenv already. Can you remove it?
