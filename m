From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite: fix cross-musl testrunner
Date: Sat, 28 Nov 2026 10:08:34 +0000
Message-ID: <592996.rc4726521791@nixpkgs.nixlore.dev>
In-Reply-To: <592996.patch.be8fec8149f2@nixpkgs.nixlore.dev>
References: <592996@nixpkgs.nixlore.dev> <592996.patch.be8fec8149f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592996#discussion_r4726521791
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -77,7 +77,18 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace-fail \
>          'if {[clang_sanitize_address]==0} {' \
>          'if {0 && [clang_sanitize_address]==0} {'
> -  '';
> +  ''
> +  +
> +    lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform && !stdenv.hostPlatform.isStatic)

```suggestion
    lib.optionalString (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform && !stdenv.hostPlatform.isStatic)
```
