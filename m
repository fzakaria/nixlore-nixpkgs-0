From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2pd: 2.61.0 -> 3.0.0
Date: Sat, 31 Oct 2026 18:12:06 +0000
Message-ID: <577836.rc4432744910@nixpkgs.nixlore.dev>
In-Reply-To: <577836.patch.6e50f92999b3@nixpkgs.nixlore.dev>
References: <577836@nixpkgs.nixlore.dev> <577836.patch.6e50f92999b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577836#discussion_r4432744910
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i2/i2pd/package.nix b/pkgs/by-name/i2/i2pd/package.nix
> @@ -35,16 +32,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  cmakeFlags = [
> +    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
> +    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
> +    (lib.cmakeBool "WITH_UPNP" upnpSupport)
>    ];
>  
> -  enableParallelBuilding = true;
> +  preConfigure = ''

In nixpkgs, we control cmake builds differently. Please update it to the following:

```
  cmakeBuildDir = "cmake-build";
  cmakeDir = "../build"; 
```
