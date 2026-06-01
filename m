From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.cudnn-frontend: 1.16.0 -> 1.24.0
Date: Mon, 01 Jun 2026 13:30:13 +0000
Message-ID: <526689.rc3334489880@nixpkgs.nixlore.dev>
In-Reply-To: <526689.patch.0deabaeb431e@nixpkgs.nixlore.dev>
References: <526689@nixpkgs.nixlore.dev> <526689.patch.0deabaeb431e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526689#discussion_r3334489880
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix b/pkgs/development/python-modules/nvidia-cudnn-frontend/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +
> +    looseversion
> +    torch
> +  ];
> +
> +  passthru.gpuCheck = finalAttrs.finalPackage.overridePythonAttrs {

Unfortunately this doesn't work, so either:
```suggestion
  passthru.gpuCheck = nvidia-cudnn-frontend.overridePythonAttrs {
```
or:
```suggestion
  passthru.gpuCheck = self.overridePythonAttrs {
```
(putting `self` in a let in block).
