From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: 0.49.0 -> 0.54.0 + split up + relicense
Date: Sat, 09 Aug 2025 11:23:57 +0000
Message-ID: <431976.rc2264673565@nixpkgs.nixlore.dev>
In-Reply-To: <431976.patch.f1277e543421@nixpkgs.nixlore.dev>
References: <431976@nixpkgs.nixlore.dev> <431976.patch.f1277e543421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431976#discussion_r2264673565
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
> @@ -73,35 +110,38 @@ buildGoModule (finalAttrs: {
> [...]
> -      lib.mapAttrsToList (
> -        module: binary:
> -        ''
> -          mv $out/bin/${lib.last (lib.splitString "/" module)} $out/bin/${binary}
> +    let
> +      builtBinaryName = lib.last (lib.splitString "/" component.module);
> +    in
> +    # rename binaries

nit: I think it's obvious what it does. Either include an example or remove comments like these :)
