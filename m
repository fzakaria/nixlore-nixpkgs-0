From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/build: build nixpkgs tarball
Date: Thu, 24 Jul 2025 07:39:59 +0000
Message-ID: <427434.rc2227693891@nixpkgs.nixlore.dev>
In-Reply-To: <427434.patch.bfb20b9feada@nixpkgs.nixlore.dev>
References: <427434@nixpkgs.nixlore.dev> <427434.patch.bfb20b9feada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427434#discussion_r2227693891
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -113,4 +113,12 @@ in
>      minimum = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.minimum; };
>    };
>    shell = import ../shell.nix { inherit nixpkgs system; };
> +  tarball = import ../pkgs/top-level/make-tarball.nix {
> +    nixpkgs = nixpkgs';

Ah, that's bad. This means we will always only test the pinned nixpkgs tarball building. But ofc, we need the current checkout.
