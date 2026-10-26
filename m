From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: 0.4.26 -> 0.4.27
Date: Mon, 26 Oct 2026 07:31:04 +0000
Message-ID: <578613.rc4374866782@nixpkgs.nixlore.dev>
In-Reply-To: <578613.rc4374582724@nixpkgs.nixlore.dev>
References: <578613@nixpkgs.nixlore.dev> <578613.rc4374582724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578613#discussion_r4374866782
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

It seems I can't use the `finalAttrs.doCheck` to compare in the keys, so I dropped this change.
