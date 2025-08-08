From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Fri, 08 Aug 2025 08:22:29 +0000
Message-ID: <431612.rc2262280728@nixpkgs.nixlore.dev>
In-Reply-To: <431612.rc2262275244@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.rc2262275244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2262280728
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

As i said, that would break the override interface of `petsc`, on which people might be relying. I see no good reason to actively break peoples setup with a somewhat pointless rename like this. See https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2262240898
