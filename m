From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Fri, 08 Aug 2025 08:25:07 +0000
Message-ID: <431612.rc2262288111@nixpkgs.nixlore.dev>
In-Reply-To: <431612.rc2262275244@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.rc2262275244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2262288111
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -98,9 +98,12 @@ let
> [...]
> -    scotch = self.callPackage scotch.override { };
> +    scotch = self.callPackage scotch.override { withPtScotch = withPtscotch; };
>      scalapack = self.callPackage scalapack.override { };
> -    mumps = self.callPackage mumps.override { };
> +    mumps = self.callPackage mumps.override {
> +      withPtScotch = withPtscotch;
> +      inherit mpiSupport;
> +    };

i am also not super convinced `callPackage` is the best approach here, it probably should be `override`. But that is a different topic, and would balloon this PR out of proportion.
