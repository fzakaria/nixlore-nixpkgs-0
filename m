From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Tue, 17 Feb 2026 09:32:25 +0000
Message-ID: <491124.rc2815868880@nixpkgs.nixlore.dev>
In-Reply-To: <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev> <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#discussion_r2815868880
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  pciutils,
> +
> +  shaderc,
> +  vulkan-headers,
> +  vulkan-loader,
> +
> +  # one of `[ null false "vulkan" ]`
> +  acceleration ? null,

I think I would rather go with:
```suggestion
  vulkanSupport ? false,
  <packages for vulkanSupport>
  rocmSupport ? false,
  <packages for rocmSupport>
  cudaSupport ? false,
  <packages for cudaSupport>
```
(This is just a suggestion - just add the acceleration you want to support.)

This seems to be a common pattern ( see https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/torch/source/default.nix or https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/wh/whisper-cpp/package.nix)
