From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Thu, 07 Aug 2025 20:01:45 +0000
Message-ID: <431612.rc2261289785@nixpkgs.nixlore.dev>
In-Reply-To: <431612.patch.134132b58d0f@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.patch.134132b58d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2261289785
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
> @@ -17,9 +17,12 @@
>    withParmetis ? false, # default to false due to unfree license
>    withPtScotch ? mpiSupport,
>  }:
> +
> +assert mpiSupport -> !stdenv.hostPlatform.isMusl;

If openmpi is broken on musl, we can mark it broken when stdenv.hostPlatform.isMusl and use `lib.meta.availableOn stdenv.hostPlatform mpi` here.
