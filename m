From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc_filesystem: disable new Clang 21 warning
Date: Thu, 16 Oct 2025 10:14:29 +0000
Message-ID: <452484.rc2435349348@nixpkgs.nixlore.dev>
In-Reply-To: <452484.patch.3d39e3e50d77@nixpkgs.nixlore.dev>
References: <452484@nixpkgs.nixlore.dev> <452484.patch.3d39e3e50d77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452484#discussion_r2435349348
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghc_filesystem/package.nix b/pkgs/by-name/gh/ghc_filesystem/package.nix
> @@ -19,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  # https://github.com/NixOS/nixpkgs/issues/451580
> +  env.NIX_CFLAGS_COMPILE = lib.optional stdenv.cc.isClang "-Wno-error=character-conversion";

```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=character-conversion";
```

Otherwise this makes evaluation fail with `error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `NIX_CFLAGS_COMPILE` attribute is of type list.`

We could also just set `NIX_CFLAGS_COMPILE` and make that a list; I'm not exactly sure which is "correct", and honestly don't have any preference
