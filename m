From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/build: build nixpkgs tarball
Date: Tue, 22 Jul 2025 20:44:14 +0000
Message-ID: <427434.rc2223788122@nixpkgs.nixlore.dev>
In-Reply-To: <427434.patch.bfb20b9feada@nixpkgs.nixlore.dev>
References: <427434@nixpkgs.nixlore.dev> <427434.patch.bfb20b9feada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427434#discussion_r2223788122
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -113,4 +113,12 @@ in
> [...]
>    };
>    shell = import ../shell.nix { inherit nixpkgs system; };
> +  tarball = import ../pkgs/top-level/make-tarball.nix {
> +    nixpkgs = nixpkgs';
> +    officialRelease = false;
> +    inherit pkgs lib-tests;
> +    # 2.28 / 2.29 take 9x longer than 2.30 or Lix.
> +    # TODO: Switch back to nixVersions.latest

Even with lix, this still takes ~1m30s, which is significantly longer than the other builds afaict.

Still, that's not the end of the world if it will avoid most (all?) channel blockers getting merged.

EDIT: Although longer than other builds, it is much shorter than a typical "eval" job. So I don't think this is a significant issue.
