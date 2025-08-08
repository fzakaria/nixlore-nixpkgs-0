From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Fri, 08 Aug 2025 08:31:21 +0000
Message-ID: <431612.rc2262301497@nixpkgs.nixlore.dev>
In-Reply-To: <431612.rc2262275244@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.rc2262275244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2262301497
X-GitHub-Login: qbisi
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

Ok, just remove this commit in petsc, i will open a pr fixing it seprately.
