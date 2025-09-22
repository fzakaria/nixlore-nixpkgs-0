From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 22 Sep 2025 16:49:55 +0000
Message-ID: <441728.rc2369396648@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2368587717@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2368587717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2369396648
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -78,13 +100,51 @@ buildPythonPackage rec {
> [...]
> +      let
> +        cudaPackages312 = cudaPackages.overrideScope (
> +          final: prev: {
> +            python3Packages = python.pkgs;
> +          }
> +        );
> +      in
> +      cudaPackages312.writeGpuTestPython

I get the following error:
`error: do not use python3Packages when building Python packages, specify each used package as a separate argument`
