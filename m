From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Tue, 17 Feb 2026 09:44:42 +0000
Message-ID: <491124.rc2815935294@nixpkgs.nixlore.dev>
In-Reply-To: <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev> <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#discussion_r2815935294
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3592,6 +3606,9 @@ with pkgs;
>      vkbasalt32 = pkgsi686Linux.vkbasalt;
>    };
>  
> +  voxtype-cpu = callPackage ../by-name/vo/voxtype/package.nix { acceleration = false; };
> +  voxtype-vulkan = callPackage ../by-name/vo/voxtype/package.nix { acceleration = "vulkan"; };

~Also the naming `<package>With<feature>` seems to be common. I would change to that.~
```suggestion
  voxtypeWithVulkan = callPackage ../by-name/vo/voxtype/package.nix { vulkanSupport = true; };
```
Though whisper-cpp uses the dash version, ollama as well :see_no_evil:
