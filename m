From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scotch: sort build inputs; make ptscotch optional
Date: Sun, 28 Sep 2025 18:52:28 +0000
Message-ID: <446322.rc2386270887@nixpkgs.nixlore.dev>
In-Reply-To: <446322.patch.c1601a2afa8b@nixpkgs.nixlore.dev>
References: <446322@nixpkgs.nixlore.dev> <446322.patch.c1601a2afa8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446322#discussion_r2386270887
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
> @@ -1,15 +1,17 @@
> [...]
> +  gfortran,
> +  bison,
> +  flex,
> +  bzip2,
>    xz,
> +  zlib,
> +  mpi,
> +  withPtScotch ? false,

```suggestion
  withPtScotch ? !stdenv.hostPlatform.isMusl,
```
The old default was to enable `PtScotch` implicitly. It might make sense to restore the old default, and only override it to false if not required, e.g. for mumps? Though that does mean we'd be building scotch twice on hydra, so i am not sure. Waiting for at least another review from either of @nim65s or @bzizou before merging this for good.
