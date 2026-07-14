From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Tue, 14 Jul 2026 16:51:55 +0000
Message-ID: <498040.rc3580989880@nixpkgs.nixlore.dev>
In-Reply-To: <498040.rc3549702254@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev> <498040.rc3549702254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3580989880
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -367,19 +390,43 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
> [...]
>          'set(PYTHON_SUPPORTED_VERSIONS' \
>          'set(PYTHON_SUPPORTED_VERSIONS "${lib.versions.majorMinor python.version}"'
> +
> +    substituteInPlace tools/build_rust.py \
> +      --replace-fail 'features=["native-tls-vendored"],' ""
>    '';
> 
> +  pythonRelaxDeps = true;

This can be justified if upstream sets `==` constraints for ~all their deps. In this case, please mention it in a comment above this line.
