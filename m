From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.9.2b -> 0.10b
Date: Wed, 03 Sep 2025 20:47:10 +0000
Message-ID: <439056.rc2320155068@nixpkgs.nixlore.dev>
In-Reply-To: <439056.patch.4f33cb46a894@nixpkgs.nixlore.dev>
References: <439056@nixpkgs.nixlore.dev> <439056.patch.4f33cb46a894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439056#discussion_r2320155068
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/aotriton/default.nix b/pkgs/development/rocm-modules/6/aotriton/default.nix
> @@ -2,226 +2,173 @@
> [...]
> +  # Set via a preConfigure hook so a valid absolute path can be
> +  # picked if nix-shell is used against this package
> +  preConfigure = ''
> +    cmakeFlagsArray+=(
> +      "-DVENV_DIR=$(pwd)/aotriton-venv/"
> +      "-DVENV_BIN_PYTHON=$(pwd)/aotriton-venv/bin/python"
> +    )
> +  '';

@pbsds how's this?
