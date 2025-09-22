From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 16:42:43 +0000
Message-ID: <444470.rc2369364051@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369210603@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369210603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369364051
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
> @@ -87,9 +86,12 @@ stdenv'.mkDerivation (finalAttrs: {
> [...]
>      findXMLCatalogs
>    ]
> -  ++ lib.optionals (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMinGW) [
> -    libiconv
> -  ]
> +  ++
> +    lib.optionals
> +      (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMinGW || stdenv.hostPlatform.isCygwin)

@RossSmyth has been working on MSVC things, but we do not have an MSVC stdenv, nor is it clear (to me at least) what one would look like, so I wouldn't worry to much about that yet.
