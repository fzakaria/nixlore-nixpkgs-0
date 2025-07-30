From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftlint: 0.59.0 -> 0.59.1, add linux support
Date: Wed, 30 Jul 2025 13:00:35 +0000
Message-ID: <429346.rc2242604900@nixpkgs.nixlore.dev>
In-Reply-To: <429346.rc2240364794@nixpkgs.nixlore.dev>
References: <429346@nixpkgs.nixlore.dev> <429346.rc2240364794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429346#discussion_r2242604900
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swiftlint/package.nix b/pkgs/by-name/sw/swiftlint/package.nix
> @@ -1,25 +1,61 @@
> [...]
> +    stdenv.cc.cc.lib
> +  ];
> +
> +  postFixup = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
> +    # Copy libxml2 library for compatibility with binary's expected .so.2 name
> +    mkdir -p $out/lib
> +    cp ${libxml2.out}/lib/libxml2.so.16.0.4 $out/lib/libxml2.so.2
> +  '';

This seems to be a repeating pattern across those derivations in the link above - needs testing of course.

```nix
  preFixup = ''
    # Fix libxml2 breakage. See https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2881757108
    mkdir -p "$out/lib"
    ln -s "${lib.getLib libxml2}/lib/libxml2.so" "$out/lib/libxml2.so.2"
  '';
