From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add darwin support
Date: Mon, 18 May 2026 16:02:58 +0000
Message-ID: <519802.rc3260329196@nixpkgs.nixlore.dev>
In-Reply-To: <519802.patch.3f09f048f14d@nixpkgs.nixlore.dev>
References: <519802@nixpkgs.nixlore.dev> <519802.patch.3f09f048f14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519802#discussion_r3260329196
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -181,8 +195,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  );
> +
>    postInstall = ''
> -    wrapProgram "$out/bin/M2" \
> +    substituteInPlace "$out/bin/M2" \
> +      --replace-fail "/bin/sh" "${runtimeShell}"
> +
> +    wrapProgram "$out/bin/M2-binary" \

`runFile` actually [calls `M2-binary`](https://github.com/Macaulay2/M2/blob/c6aff10750a8b8a7e221f04c72d3d8b90c902ea9/M2/Macaulay2/m2/run.m2#L119), so perhaps wrapping `M2-binary` instead of `M2` would solve the `ForeignFunctions` issue on Darwin?
