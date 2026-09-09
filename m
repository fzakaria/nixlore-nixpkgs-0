From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voxtype: add HIP variant
Date: Wed, 09 Sep 2026 12:05:44 +0000
Message-ID: <557139.rc3968119091@nixpkgs.nixlore.dev>
In-Reply-To: <557139.patch.59ac9c471d9d@nixpkgs.nixlore.dev>
References: <557139@nixpkgs.nixlore.dev> <557139.patch.59ac9c471d9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557139#discussion_r3968119091
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2942,6 +2942,7 @@ with pkgs;
>  
>    voxtype-vulkan = callPackage ../by-name/vo/voxtype/package.nix { vulkanSupport = true; };

Would be nice to convert these to `pkgs/by-name/vo/voxtype-{vulkan,onnx,hip}/package.nix` files that use `voxtype.override`. Use `}@args` there, so all of the rest of arguments (besides `voxtype` argument itself), will be passed to the `.override` expression. Please also do that in a separate commit, prior to the main commit of the PR.
