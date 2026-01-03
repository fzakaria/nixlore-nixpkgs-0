From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-spellcheck: fix build with gcc15
Date: Sat, 03 Jan 2026 07:28:47 +0000
Message-ID: <475996.rc2658778634@nixpkgs.nixlore.dev>
In-Reply-To: <475996.patch.4ce3a4d1b891@nixpkgs.nixlore.dev>
References: <475996@nixpkgs.nixlore.dev> <475996.patch.4ce3a4d1b891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475996#discussion_r2658778634
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-spellcheck/package.nix b/pkgs/by-name/ca/cargo-spellcheck/package.nix
> @@ -19,6 +20,8 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ rustPlatform.bindgenHook ];
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-std=gnu17";

```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.cc.isClang) "-std=gnu17";
```
