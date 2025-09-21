From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk,nixos/amdvlk: drop
Date: Sun, 21 Sep 2025 06:21:55 +0000
Message-ID: <444693.rc2365968765@nixpkgs.nixlore.dev>
In-Reply-To: <444693.patch.a0201020e257@nixpkgs.nixlore.dev>
References: <444693@nixpkgs.nixlore.dev> <444693.patch.a0201020e257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444693#discussion_r2365968765
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
> @@ -97,7 +97,7 @@ example:
> 
>  ```ShellSession
>  $ export \
> -  VK_ICD_FILENAMES=`nix-build '<nixpkgs>' --no-out-link -A amdvlk`/share/vulkan/icd.d/amd_icd64.json
> +  VK_ICD_FILENAMES=`nix-build '<nixpkgs>' --no-out-link -A mesa`/share/vulkan/icd.d/radeon_icdx86_64.json
>  ```
>  The second mechanism is to add the Vulkan driver package to

Which package specifically for vulkan that needs to be added in `hardware.graphics.extraPackages`?

Mesa is part of the system by default and does not need any workaround as far as I can see.

Also `share/vulkan` dir is empty for me, but somehow `vulkan-tools`'s `vulkaninfo` works by default?
```
❯  ls /run/current-system/sw/share/vulkan 
```
https://github.com/user-attachments/assets/52719d6e-800e-4b5a-9b72-622ea53ae5a0

These paths are not in `environment.pathsToLink`, should we add them there? CC @K900.
