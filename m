From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 16:20:38 +0000
Message-ID: <444470.rc2369259717@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369259717
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -43,12 +43,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      substituteInPlace configure \
> +        --replace '/usr/bin/libtool' '${stdenv.cc.targetPrefix}ar' \
> +        --replace 'AR="libtool"' 'AR="${stdenv.cc.targetPrefix}ar"' \
> +        --replace 'ARFLAGS="-o"' 'ARFLAGS="-r"'
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isCygwin ''
> +      substituteInPlace win32/zlib.def \
> +        --replace-fail 'gzopen_w' ""

Add comment explaining this?
