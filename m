From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Thu, 07 Aug 2025 19:57:30 +0000
Message-ID: <431612.rc2261282900@nixpkgs.nixlore.dev>
In-Reply-To: <431612.patch.0a9433bc44cb@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.patch.0a9433bc44cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2261282900
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
> @@ -10,6 +10,7 @@
>    stdenv,
>    zlib,
>    xz,
> +  withPtScotch ? !stdenv.hostPlatform.isMusl,

can we make ptscotch a separate variant of scotch by setting the make target?
This approach should involve treewide change in mumps/petsc.
