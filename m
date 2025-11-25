From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvc5: fix by using CaDiCaL 2.1.3
Date: Tue, 25 Nov 2025 04:37:22 +0000
Message-ID: <464464.rc2558521140@nixpkgs.nixlore.dev>
In-Reply-To: <464464.patch.fe08f2ab9890@nixpkgs.nixlore.dev>
References: <464464@nixpkgs.nixlore.dev> <464464.patch.fe08f2ab9890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464464#discussion_r2558521140
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13648,6 +13648,10 @@ with pkgs;
>      stdenv = gccStdenv;
>    };
>  
> +  cvc5 = callPackage ../by-name/cv/cvc5/package.nix {
> +    cadical = cadical.override { version = "2.1.3"; };

You should have used
```nix
let cadical' = cadical.override { version = "2.1.3"; }; in
```
in `pkgs/by-name/cv/cvc5/package.nix` instead.
