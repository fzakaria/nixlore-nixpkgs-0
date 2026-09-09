From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: pass target triple when cross-compiling
Date: Wed, 09 Sep 2026 00:42:59 +0000
Message-ID: <558886.rc3963577315@nixpkgs.nixlore.dev>
In-Reply-To: <558886.patch.44869a3612a4@nixpkgs.nixlore.dev>
References: <558886@nixpkgs.nixlore.dev> <558886.patch.44869a3612a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558886#discussion_r3963577315
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
> @@ -4,9 +4,15 @@
> [...]
>    runCommand,
>    runCommandCC,
> +  stdenv,
>  }:
>  let
>    clang = rust-bindgen-unwrapped.clang;
> +  targetFlag =
> +    if stdenv.targetPlatform != stdenv.hostPlatform then

Same here.

```suggestion
    if (!lib.systems.equals stdenv.targetPlatform stdenv.hostPlatform) then
```
