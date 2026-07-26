From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: find the driver's graphics configs
Date: Sun, 26 Jul 2026 15:28:10 +0000
Message-ID: <539636.rc3652817125@nixpkgs.nixlore.dev>
In-Reply-To: <539636.rc3621489169@nixpkgs.nixlore.dev>
References: <539636@nixpkgs.nixlore.dev> <539636.rc3621489169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539636#discussion_r3652817125
X-GitHub-Login: Kiskae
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

Agreed, we already mount the `lib` output of the nvidia driver in its canonical nix path inside of the container, so the regular ICDs should work without any changes.

In addition isn't this dependent on the `mount-nvidia-docker-1-directories` option since I don't see how the nvidia driver appears on the regular path otherwise.
