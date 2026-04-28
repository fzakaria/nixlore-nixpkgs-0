From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Tue, 28 Apr 2026 11:20:38 +0000
Message-ID: <509697.rc3153660406@nixpkgs.nixlore.dev>
In-Reply-To: <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3153660406
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -922,7 +930,12 @@ let
>            }
>          );
>  
> -        inherit passthru overrideAttrs;
> +        devShell = stdenvDevShell {
> +          # TODO bring `finalPackage` into scope here.
> +          drv = overrideAttrs (o: { });

I don't think we should be passing the whole package. Instead, the `derivationArgs` should be sufficient.
We should not make the `devShell` inherit unnecessary attributes like
```nix
nix-repl> hello.devShell.meta.description
"Program that produces a familiar, friendly greeting"
```

because a shell derivation *is* not its package.
