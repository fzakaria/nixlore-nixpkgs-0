From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: pass target triple when cross-compiling
Date: Wed, 09 Sep 2026 00:42:31 +0000
Message-ID: <558886.rc3963575289@nixpkgs.nixlore.dev>
In-Reply-To: <558886.patch.44869a3612a4@nixpkgs.nixlore.dev>
References: <558886@nixpkgs.nixlore.dev> <558886.patch.44869a3612a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558886#discussion_r3963575289
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -132,6 +132,9 @@
>      substitutions = {
>        libclang = (lib.getLib clang.cc);
>        inherit clang;
> +      targetFlag = lib.optionalString (
> +        stdenv.targetPlatform != stdenv.hostPlatform

https://github.com/NixOS/nixpkgs/blob/6e90d09d59dde7442b03cde4a2682b415f78848c/lib/systems/default.nix#L32-L47


```suggestion
        !lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform
```
