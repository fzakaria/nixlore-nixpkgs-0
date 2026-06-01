From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.cudnn-frontend: 1.16.0 -> 1.24.0
Date: Mon, 01 Jun 2026 11:50:39 +0000
Message-ID: <526689.rc3333874099@nixpkgs.nixlore.dev>
In-Reply-To: <526689.patch.0deabaeb431e@nixpkgs.nixlore.dev>
References: <526689@nixpkgs.nixlore.dev> <526689.patch.0deabaeb431e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526689#discussion_r3333874099
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix b/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  nlohmann_json,
> +
> +  # nativeCheckInputs
> +  pytestCheckHook,
> +  looseversion,
> +  torch,
> +}:
> +buildPythonPackage (finalAttrs: {

```suggestion
buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
```
