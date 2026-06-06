From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.triton-bin: revisit cuda & rocm patching
Date: Sat, 06 Jun 2026 23:04:00 +0000
Message-ID: <504354.rc3368414769@nixpkgs.nixlore.dev>
In-Reply-To: <504354.rc3012181527@nixpkgs.nixlore.dev>
References: <504354@nixpkgs.nixlore.dev> <504354.rc3012181527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504354#discussion_r3368414769
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix
> @@ -37,11 +32,20 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    ''
> +    # FileNotFoundError: [Errno 2] No such file or directory: '/sbin/ldconfig'
> +    + ''
> +      BACKENDS_DIR="$out/${python.sitePackages}/triton/backends"
> +      substituteInPlace \
> +        $BACKENDS_DIR/amd/driver.py \
> +        $BACKENDS_DIR/nvidia/driver.py \
> +        --replace-fail "/sbin/ldconfig" "${lib.getExe' glibc "ldconfig"}"

Indeed, I refactored the patching.

I introduced a "breaking" change by gating the existing `ptxas` symlink creation under `config.cudaSupport`, which is more correct I think.
