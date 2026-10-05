From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper-sws-extension: fix build with GCC 16
Date: Mon, 05 Oct 2026 13:40:59 +0000
Message-ID: <570294.rc4184629052@nixpkgs.nixlore.dev>
In-Reply-To: <570294.patch.5c62ca6becb6@nixpkgs.nixlore.dev>
References: <570294@nixpkgs.nixlore.dev> <570294.patch.5c62ca6becb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570294#discussion_r4184629052
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaper-sws-extension/linux.nix b/pkgs/by-name/re/reaper-sws-extension/linux.nix
> @@ -36,4 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [ gtk3 ];
>  
> +  # remove after a release with https://github.com/reaper-oss/sws/commit/1eac4cba4d3f6f845c82689949f9afdfb5f35d25 lands
> +  env.NIX_CFLAGS_COMPILE = "-std=gnu++17";

```suggestion
  cmakeFlags = [ (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17") ];
```
[nit] wherever possible, the "correct" way is to let cmake/the build system handle standards, rather than sort of "going behind its back" like adding flags to the compiler wrapper does.

this is a nit, so feel free to just ping me if you don't want to apply this and i'll merge this either way.
