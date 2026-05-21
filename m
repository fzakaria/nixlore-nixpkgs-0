From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angle: fix pkgsStatic.angle
Date: Thu, 21 May 2026 15:43:40 +0000
Message-ID: <522685.rc3282474638@nixpkgs.nixlore.dev>
In-Reply-To: <522685.patch.01f80aebbd1f@nixpkgs.nixlore.dev>
References: <522685@nixpkgs.nixlore.dev> <522685.patch.01f80aebbd1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522685#discussion_r3282474638
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
> @@ -131,49 +131,57 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  '';
> +  installPhase =
> +    let
> +      hostPlatformLibraryExtension =
> +        if stdenv.hostPlatform.isStatic then
> +          stdenv.hostPlatform.extensions.staticLibrary
> +        else
> +          stdenv.hostPlatform.extensions.sharedLibrary;

This has the same meaning
```suggestion
      hostPlatformLibraryExtension = stdenv.hostPlatform.extensions.library;
```
