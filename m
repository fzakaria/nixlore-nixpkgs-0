From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Tue, 28 Apr 2026 20:15:13 +0000
Message-ID: <509697.rc3156910321@nixpkgs.nixlore.dev>
In-Reply-To: <509697.rc3153660406@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.rc3153660406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3156910321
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

> more efficient stdenv overrideAttrs

`overrideAttrs` is a whole re-evaluation of the user-provided package function, so avoiding that would actually be cheaper.

But my main concern is actually that calling the package function again with `devShell` tweaks applied could both break, and expose implementation details we may want to change.
For instance, users could start to rely on `finalAttrs.__isDevShell`, locking us into this overriding pattern, but more worryingly, some it makes the `devShell` logic brittle: if the user package function relies on anything in `finalAttrs` to remain unmodified (which is their reasonable assumption!), the call may fail, leaving users stuck without a devshell.
`derivationArgs` is less susceptible to this kind of problem.
It's not perfect either (borrowing from some of `nix develop`'s other coupling mistakes), but at least those bugs will be fixable eventually without the added complexity of re-evaluating the fixpoint.
