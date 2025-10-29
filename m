From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Wed, 29 Oct 2025 07:17:42 +0000
Message-ID: <456138.rc2471961234@nixpkgs.nixlore.dev>
In-Reply-To: <456138.rc2471108595@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev> <456138.rc2471108595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#discussion_r2471961234
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -173,6 +173,8 @@ in
>  
>    newScope = extra: lib.callPackageWith (pkgsForCall // extra);
>  
> +  pkgs = if actuallySplice then splicedPackages // { recurseForDerivations = false; } else pkgs;

It's not a `let` but just a regular attrset definition here - without `rec`. The `pkgs` here is from line 17, `lib: pkgs: actuallySplice:`, i.e. function args.
