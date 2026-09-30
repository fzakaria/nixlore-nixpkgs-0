From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbuculum: fix build with gcc-16
Date: Wed, 30 Sep 2026 17:04:32 +0000
Message-ID: <568724.rc4147220604@nixpkgs.nixlore.dev>
In-Reply-To: <568724.patch.b1e0f329ecd9@nixpkgs.nixlore.dev>
References: <568724@nixpkgs.nixlore.dev> <568724.patch.b1e0f329ecd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568724#discussion_r4147220604
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbuculum/package.nix b/pkgs/by-name/or/orbuculum/package.nix
> @@ -39,8 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
>      popd
>    '';
>  
> -  # fix build w/ glibc-2.44
> -  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
> +  # fix build w/ glibc-2.44, gcc-14

```suggestion
  # fix build w/ glibc-2.44, gcc-16
  # unused variables: https://github.com/orbcode/orbuculum/issues/171
```
this is a gcc 16 change, not a gcc 14 one. also, can we link to the upstream issue just so that someone knows when they can remove this flag?
