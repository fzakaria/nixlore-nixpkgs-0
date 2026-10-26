From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: 0.4.26 -> 0.4.27
Date: Mon, 26 Oct 2026 06:42:17 +0000
Message-ID: <578613.rc4374582724@nixpkgs.nixlore.dev>
In-Reply-To: <578613.patch.c5aae3e07124@nixpkgs.nixlore.dev>
References: <578613@nixpkgs.nixlore.dev> <578613.patch.c5aae3e07124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578613#discussion_r4374582724
X-GitHub-Login: eljamm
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

What's the reason behind this change?

PS: the condition would be more correct as `finalAttrs.doCheck` in all cases.
