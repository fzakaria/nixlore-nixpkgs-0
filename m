From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: cleanup, fix cuda build
Date: Tue, 08 Sep 2026 06:34:44 +0000
Message-ID: <561033.rc3955009847@nixpkgs.nixlore.dev>
In-Reply-To: <561033.rc3952695197@nixpkgs.nixlore.dev>
References: <561033@nixpkgs.nixlore.dev> <561033.rc3952695197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561033#discussion_r3955009847
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceres-solver/package.nix b/pkgs/by-name/ce/ceres-solver/package.nix
> @@ -1,47 +1,96 @@
> [...]
> -    suitesparse
>      metis
> +    suitesparse
>    ];
>  
>    cmakeFlags = [
> -    "-DBUILD_SHARED_LIBS=${if enableStatic then "OFF" else "ON"}"
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" (!enableStatic))

Nice catch. Done.
