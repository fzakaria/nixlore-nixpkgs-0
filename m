From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Tue, 07 Apr 2026 06:50:03 +0000
Message-ID: <498040.rc3043309199@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3043309199
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -584,11 +586,46 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
> [...]
> +      "--set"
> +      "HIP_DEVICE_LIB_PATH"
> +      "${rocmPackages.rocm-device-libs}/amdgcn/bitcode"
> +
> +      "--prefix"
> +      "PATH"
> +      ":"
> +      "${rocmPackages.clr}/bin"

TODO: For launching by systemd also wants bash, because ninja runs `sh -c ...`
