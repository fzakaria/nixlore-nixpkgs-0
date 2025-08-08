From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Fri, 08 Aug 2025 07:56:18 +0000
Message-ID: <431612.rc2262216685@nixpkgs.nixlore.dev>
In-Reply-To: <431612.rc2261282900@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.rc2261282900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2262216685
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
> @@ -10,6 +10,7 @@
>    stdenv,
>    zlib,
>    xz,
> +  withPtScotch ? !stdenv.hostPlatform.isMusl,

Further: `mpi` is broken on musl, because `libpsm2` is broken on musl. `lib.meta.availableOn` does not return false if something is broken, and it certainly does not return false if a dependency of something is broken. It only respects `badPlatforms` of the package itself. We do not have a way to do `badPlatforms` for musl afaik.
