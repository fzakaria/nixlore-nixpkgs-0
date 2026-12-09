From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {s2n-tls,aws-c-cal}: build against aws-lc
Date: Wed, 09 Dec 2026 20:48:07 +0000
Message-ID: <599961.rc4863410398@nixpkgs.nixlore.dev>
In-Reply-To: <599961.patch.f10815ecf8e9@nixpkgs.nixlore.dev>
References: <599961@nixpkgs.nixlore.dev> <599961.patch.f10815ecf8e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599961#discussion_r4863410398
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-c-cal/package.nix b/pkgs/by-name/aw/aws-c-cal/package.nix
> @@ -22,17 +22,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    cmakeFlags = [
> -    "-DBUILD_SHARED_LIBS=ON"
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" stdenv.hostPlatform.hasSharedLibraries)
>    ];
>  
> +  postInstall = ''
> +    # Force consumers to look up aws-lc in config mode, lookup would fail otherwise
> +    substituteInPlace "$out/lib/cmake/aws-c-cal/aws-c-cal-config.cmake" \

```suggestion
  postPatch = ''
    # Force consumers to look up aws-lc in config mode, lookup would fail otherwise
    substituteInPlace cmake/aws-c-cal-config.cmake \
```
