From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: cleanup, fix cuda build
Date: Tue, 08 Sep 2026 06:49:31 +0000
Message-ID: <561033.rc3955111040@nixpkgs.nixlore.dev>
In-Reply-To: <561033.rc3955034665@nixpkgs.nixlore.dev>
References: <561033@nixpkgs.nixlore.dev> <561033.rc3955034665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561033#discussion_r3955111040
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceres-solver/package.nix b/pkgs/by-name/ce/ceres-solver/package.nix
> @@ -1,47 +1,96 @@
> [...]
> +    cmake
> +  ]
> +  ++ lib.optionals cudaSupport [
> +    cudaPackages.cuda_nvcc
> +  ];
> +
> +  buildInputs =
> +    lib.optionals runTests [

I think it's more correct to have the derivation "complete", and `passthru.tests` be a simple `overrideAttrs`.
I removed `runTests` in favor of `doCheck` though.
