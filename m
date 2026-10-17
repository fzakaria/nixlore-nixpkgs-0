From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libloot: 0.25.5 -> 0.29.6; limo: unbreak with newer libloot
Date: Sat, 17 Oct 2026 21:45:52 +0000
Message-ID: <575387.rc4304644214@nixpkgs.nixlore.dev>
In-Reply-To: <575387.patch.0524854ae6be@nixpkgs.nixlore.dev>
References: <575387@nixpkgs.nixlore.dev> <575387.patch.0524854ae6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575387#discussion_r4304644214
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libloot/package.nix b/pkgs/by-name/li/libloot/package.nix
> @@ -63,142 +52,46 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  preConfigure = ''
> +    cd cpp
> +  '';
> +
>    postConfigure = lib.optionalString finalAttrs.finalPackage.doCheck ''
>      cp -r --no-preserve=all ${finalAttrs.passthru.testing-plugins} ../testing-plugins

Pre-existing, but I spotted while reviewing: `testing-plugins` does not really need to be a passthru, if we're gonna use it in the build anyway.[^1]

If it were a plain non-passthru drv-attr (and it was renamed to avoid `-`), then we'd be able to use a shell variable:
```suggestion
    cp -r --no-preserve=all "$testing_plugins" ../testing-plugins
```

[^1]: passthru exists for attrs that aren't part of the build, usually so that changes to them don't cause rebuilds.
