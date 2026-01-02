From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucobol: fix build with GCC 15
Date: Fri, 02 Jan 2026 04:54:39 +0000
Message-ID: <475950.rc2656830119@nixpkgs.nixlore.dev>
In-Reply-To: <475950.patch.9902e051dbad@nixpkgs.nixlore.dev>
References: <475950@nixpkgs.nixlore.dev> <475950.patch.9902e051dbad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475950#discussion_r2656830119
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
> @@ -91,9 +91,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      # Darwin needs -Wno-error=implicit-function-declaration for xmlCleanupParser
> +      darwinFlags = "-Wno-error=implicit-function-declaration";
> +      # GCC 15+ needs additional flags for incompatible pointer type errors
> +      gcc15Flags = "-Wno-error=incompatible-pointer-types -std=gnu11";
> +    in
> +    if stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "15.0.0" then
> +      gcc15Flags
> +    else if stdenv.hostPlatform.isDarwin then

```suggestion
    else if stdenv.cc.isClang then
```

I guess
