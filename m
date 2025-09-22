From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 16:05:13 +0000
Message-ID: <444470.rc2369190766@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369190766
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
> @@ -23,9 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  patches = lib.optionals stdenv.hostPlatform.isWindows [
> -    ./0001-Add-exe-extension-for-MS-Windows-binaries.patch
> -  ];
> +  patches =
> +    lib.optionals (stdenv.hostPlatform.isWindows && !stdenv.hostPlatform.isUnix) [
> +      ./0001-Add-exe-extension-for-MS-Windows-binaries.patch
> +    ]
> +    ++ lib.optional stdenv.hostPlatform.isCygwin ./fix-cygwin-build.patch;

How similar are these two patches, can we combine them?

Also, we should ideally introduce make variables so we can have an unconditionally-applied patch, and send it upstream.
