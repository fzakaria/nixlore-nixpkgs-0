From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esh: 0.1.1 -> 0.3.2
Date: Sat, 28 Nov 2026 21:15:21 +0000
Message-ID: <516334.rc4728835001@nixpkgs.nixlore.dev>
In-Reply-To: <516334.patch.c93d5e8a49d1@nixpkgs.nixlore.dev>
References: <516334@nixpkgs.nixlore.dev> <516334.patch.c93d5e8a49d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516334#discussion_r4728835001
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esh/package.nix b/pkgs/by-name/es/esh/package.nix
> @@ -22,31 +25,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    substituteInPlace tests/test-cli-dump.exp \
> +        --replace-fail '!/bin/sh' '!${runtimeShell}'
> +    substituteInPlace tests/test-eval-error.t \
> +        --replace-fail 'cut' '${coreutils}/bin/cut' \
> +        --replace-fail ' rev' ' ${util-linux}/bin/rev'
> +    substituteInPlace tests/test-eval-error-nested.t \
> +        --replace-fail 'cut' '${coreutils}/bin/cut' \
> +        --replace-fail ' rev' ' ${util-linux}/bin/rev'

```suggestion
        --replace-fail ' rev' ' ${util-linux}/bin/rev'
  '';
```
