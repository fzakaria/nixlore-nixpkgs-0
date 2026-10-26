From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: 0.4.26 -> 0.4.27
Date: Mon, 26 Oct 2026 06:49:32 +0000
Message-ID: <578613.rc4374622834@nixpkgs.nixlore.dev>
In-Reply-To: <578613.rc4374582724@nixpkgs.nixlore.dev>
References: <578613@nixpkgs.nixlore.dev> <578613.rc4374582724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578613#discussion_r4374622834
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
> @@ -166,9 +169,14 @@ buildNpmPackage (finalAttrs: {
> [...]
> +    writableTmpDirAsHomeHook
> +    xvfb-run
> +  ];
> +
>    # chromium package not available for darwin
>    doCheck = stdenv.hostPlatform.isLinux;
> -  checkPhase = lib.optionalString (stdenv.hostPlatform.isLinux) /* sh */ ''
> +  ${if stdenv.hostPlatform.isLinux then "checkPhase" else null} = /* sh */ ''

Not a required change, I am just removing `checkPhase` attribute from the darwin derivation fully instead of keeping it as an empty string. I saw it in https://github.com/NixOS/nixpkgs/pull/578407/changes#diff-3ec59089d5fa70d6f8e4cd64155100d2d818deda53cc228cf199714e2c62f4e4R33-R34

I think it is more accurate.
