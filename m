From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper-reapack-extension: 1.2.5 -> 1.2.6, fix build with GCC 16
Date: Mon, 05 Oct 2026 13:48:54 +0000
Message-ID: <570291.rc4184708049@nixpkgs.nixlore.dev>
In-Reply-To: <570291.patch.d8c4e51c7448@nixpkgs.nixlore.dev>
References: <570291@nixpkgs.nixlore.dev> <570291.patch.d8c4e51c7448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570291#discussion_r4184708049
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaper-reapack-extension/linux.nix b/pkgs/by-name/re/reaper-reapack-extension/linux.nix
> @@ -54,4 +54,5 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    cmakeFlags = [ "-Wno-dev" ];
>  
> +  env.NIX_CFLAGS_COMPILE = "-std=gnu++17";

```suggestion
  cmakeFlags = [
    "-Wno-dev"
    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
  ];
```

[nit] wherever possible, the "correct" way is to let cmake/the build system handle standards, rather than sort of "going behind its back" like adding flags to the compiler wrapper does.

this is a nit, so feel free to just ping me if you don't want to apply this and i'll merge this either way.
