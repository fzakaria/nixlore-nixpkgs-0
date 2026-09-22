From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 04:47:36 +0000
Message-ID: <505237.rc4068522146@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.170eac969cb9@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.170eac969cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4068522146
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-sim/package.nix b/pkgs/by-name/gz/gz-sim/package.nix
> @@ -0,0 +1,275 @@
> [...]
> +      # libglvnd find an EGL implementation for both GUI and headless
> +      # rendering.  --set-default means users can override (e.g. for NVIDIA).
> +      "--set-default __EGL_VENDOR_LIBRARY_FILENAMES ${mesa}/share/glvnd/egl_vendor.d/50_mesa.json"
> +      # Vulkan ICD discovery for non-NixOS systems.  Mesa's Lavapipe is a
> +      # software Vulkan driver, suitable for headless and VMs without GPU
> +      # Vulkan.  --set-default means nixGL or the user can override for
> +      # hardware Vulkan (e.g. NVIDIA).
> +      "--set-default VK_DRIVER_FILES ${mesa}/share/vulkan/icd.d/lvp_icd.${stdenv.hostPlatform.parsed.cpu.name}.json"

Again, this should probably depend on `vulkan-loader`/`autoAddDriverRunpath` instead of environment flags
