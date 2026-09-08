From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: cleanup, fix cuda build
Date: Tue, 08 Sep 2026 06:52:37 +0000
Message-ID: <561033.rc3955137327@nixpkgs.nixlore.dev>
In-Reply-To: <561033.rc3955034665@nixpkgs.nixlore.dev>
References: <561033@nixpkgs.nixlore.dev> <561033.rc3955034665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561033#discussion_r3955137327
X-GitHub-Login: joe-saronic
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

That is indeed much more elegant. I have learned much from your edits to my PRs and yours.
