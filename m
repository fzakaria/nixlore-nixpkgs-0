From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: init at 2.12
Date: Mon, 06 Apr 2026 22:06:24 +0000
Message-ID: <473703.rc3041925213@nixpkgs.nixlore.dev>
In-Reply-To: <473703.patch.a0f2a8a1efa7@nixpkgs.nixlore.dev>
References: <473703@nixpkgs.nixlore.dev> <473703.patch.a0f2a8a1efa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473703#discussion_r3041925213
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
> @@ -0,0 +1,272 @@
> [...]
> +
> +    NVTE_CMAKE_EXTRA_ARGS = toString [
> +      (cmakeFeature "CUDNN_FRONTEND_INCLUDE_DIR" "${getInclude cudaPackages.cudnn-frontend}/include")
> +    ];
> +
> +    NVTE_UB_WITH_MPI = if withMpi then 1 else 0;
> +    # NOTE: Make sure to use mpi from buildPackages to match the spliced version created through nativeBuildInputs.
> +    MPI_HOME = optionalString withMpi (getLib mpi).outPath;

How is this "use mpi from buildPackages"?
