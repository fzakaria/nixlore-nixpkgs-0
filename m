From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: find the driver's graphics configs
Date: Tue, 21 Jul 2026 10:55:05 +0000
Message-ID: <539636.rc3621489169@nixpkgs.nixlore.dev>
In-Reply-To: <539636@nixpkgs.nixlore.dev>
References: <539636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539636#discussion_r3621489169
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -259,6 +269,23 @@
> [...]
> +            # ignored, as the loader queries the driver directly.
> +            vulkan-icd-manifest = pkgs.writeText "nvidia-icd.json" (
> +              builtins.toJSON {
> +                file_format_version = "1.0.0";
> +                ICD = {
> +                  library_path = "libGLX_nvidia.so.0";
> +                  api_version = "1.3.0";
> +                };

These report as file format version 1.0.1 and API version 1.4.329 on my host system's `nvidia_icd.json`. As the nix store path for libGLX is already mounted, can't we directly mount `/run/opengl-driver/share/vulkan/icd.d/nvidia_icd.json` here as well?

cc @NixOS/cuda-maintainers @Kiskae
