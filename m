From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usrsctp: make unused-but-set-variable non-fatal for gcc 16
Date: Sun, 26 Jul 2026 12:05:27 +0000
Message-ID: <537391.rc3652438555@nixpkgs.nixlore.dev>
In-Reply-To: <537391.patch.c249d818530c@nixpkgs.nixlore.dev>
References: <537391@nixpkgs.nixlore.dev> <537391.patch.c249d818530c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537391#discussion_r3652438555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usrsctp/package.nix b/pkgs/by-name/us/usrsctp/package.nix
> @@ -38,6 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  # GCC 16's unused variable analysis is more advanced, leading to a build
> +  # failure since usrsctp builds with -Wno-error.
> +  # https://github.com/sctplab/usrsctp/pull/744
> +  cmakeFlags = [ (lib.cmakeFeature "CMAKE_C_FLAGS" "-Wno-error=unused-but-set-variable") ];

```suggestion
  # Redece the churn on compiler updates
  cmakeFlags = [ (lib.cmakeBool "sctp_werror" false) ];
```
