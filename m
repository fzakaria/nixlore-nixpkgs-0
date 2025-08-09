From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Sat, 09 Aug 2025 00:02:00 +0000
Message-ID: <431612.rc2264144215@nixpkgs.nixlore.dev>
In-Reply-To: <431612.rc2262390475@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.rc2262390475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2264144215
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
> @@ -17,9 +17,12 @@
> [...]
>    withPtScotch ? mpiSupport,
>  }:
> +
> +assert mpiSupport -> !stdenv.hostPlatform.isMusl;
>  assert withParmetis -> mpiSupport;
>  assert withPtScotch -> mpiSupport;
>  let
> +  scotch' = scotch.override { inherit withPtScotch; };

I see, we need to minimize the closure size of mumps/scotch when we dont need mpi. Now only petsc/mumps depend on scotch, I will open a pr to set withPtScotch by default false.
