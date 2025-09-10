From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: Make gccgo look like go
Date: Wed, 10 Sep 2025 15:20:50 +0000
Message-ID: <430137.rc2337122050@nixpkgs.nixlore.dev>
In-Reply-To: <430137.rc2334565311@nixpkgs.nixlore.dev>
References: <430137@nixpkgs.nixlore.dev> <430137.rc2334565311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430137#discussion_r2337122050
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9772,6 +9772,10 @@ with pkgs;
>      go = buildPackages.go_1_25;
>    };
>  
> +  buildGccGoModule = callPackage ../build-support/go/module.nix {
> +    go = buildPackages.gccgo;
> +  };
> +

I have no strong opinion on this being usable as a separate function, i just figured that'd make it easier to use gccgo for a single package.
```nix
pkgs.gotree.override {
  buildGoModule = pkgs.buildGoModule.override {
    go = pkgs.gccgo;
  };
}
```
vs
```nix
pkgs.gotree.override {
  buildGoModule = pkgs.buildGccGoModule;
}
```

(or overlay ig)

> (which I assume we don't)

Iunno if it would maybe make sense to have a gccgo test case somewhere? But ig that could also be done by just overriding `go` of `buildGoModule`.
