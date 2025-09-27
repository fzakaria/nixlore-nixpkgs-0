From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scotch: sort build inputs; make ptscotch optional
Date: Sat, 27 Sep 2025 15:34:32 +0000
Message-ID: <446322.rc2384216622@nixpkgs.nixlore.dev>
In-Reply-To: <446322.patch.c1601a2afa8b@nixpkgs.nixlore.dev>
References: <446322@nixpkgs.nixlore.dev> <446322.patch.c1601a2afa8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446322#discussion_r2384216622
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
> @@ -1,15 +1,17 @@
> [...]
> +  bison,
> +  flex,
> +  bzip2,
>    xz,
> +  zlib,
> +  mpi,
> +  withPtScotch ? false,
> +  testers,

It used to be lexicographic ordering, and now its all over the place. You made a point in ordering things, but i don't get what order you were going for. lib/stdenv/fetch first and testers last, okay - but everything in between is still less logical than it was before your changes...
