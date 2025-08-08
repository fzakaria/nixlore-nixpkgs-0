From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Fri, 08 Aug 2025 22:54:58 +0000
Message-ID: <431612.rc2264101000@nixpkgs.nixlore.dev>
In-Reply-To: <431612.rc2262390475@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.rc2262390475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2264101000
X-GitHub-Login: GrimmTheShrimp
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

`openmpi` is introducing a perl dependency. If we build `mumps` without `PtScotch`, we shouldn't add it to `scotch` to avoid that `perl` dependency in runtime closure. In fact this was my key motivation to even start looking into this! This should stay for the sake of perlless-ness.
