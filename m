From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vkd3d-proton: 3.0.1 -> 3.2, add derivation with DLLs
Date: Sat, 05 Dec 2026 16:23:30 +0000
Message-ID: <541792.rc4811987617@nixpkgs.nixlore.dev>
In-Reply-To: <541792.rc4632680077@nixpkgs.nixlore.dev>
References: <541792@nixpkgs.nixlore.dev> <541792.rc4632680077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541792#discussion_r4811987617
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
> @@ -4,47 +4,72 @@
> [...]
> +          description = "Fork of VKD3D, which aims to implement the full Direct3D 12 API on top of Vulkan";
> +          license = lib.licenses.lgpl21Plus;
> +          maintainers = [ ];
> +          platforms = if isWindows then lib.platforms.windows else wine.meta.platforms;
> +        };
> +      }
> +      // lib.optionalAttrs isWindows {
> +        mesonBuildType = "release";

TBH it is hard to discern, what nixpkgs' default build type is. I have checked and actually "release" is the default in nixpkgs, so I have removed this redundancy.

Edit: actually "release" is not the default. I have changed, that both are built in release mode.
