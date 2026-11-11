From: "zeusec" <zeusec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: find the driver's graphics configs
Date: Wed, 11 Nov 2026 15:33:35 +0000
Message-ID: <539636.rc4539850300@nixpkgs.nixlore.dev>
In-Reply-To: <539636.rc3693133064@nixpkgs.nixlore.dev>
References: <539636@nixpkgs.nixlore.dev> <539636.rc3693133064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539636#discussion_r4539850300
X-GitHub-Login: zeusec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -315,6 +325,16 @@
>                  containerPath = "/usr/local/nvidia/lib64";
>                }
>              ])
> +            (lib.mkIf config.hardware.nvidia-container-toolkit.mount-nvidia-graphics-config [
> +              {
> +                hostPath = "${lib.getLib nvidia-driver}/share/glvnd/egl_vendor.d/10_nvidia.json";
> +                containerPath = "/usr/share/glvnd/egl_vendor.d/10_nvidia.json";

The `nvidia-ctk` already mounts these itself, it just wasn't finding them on NixOS, so I dropped the mounts and now pass `--config-search-path` for the driver's `share` instead. The container paths are whatever upstream picks.

On the `exportReferencesGraph` item in #290609... I don't think it covers this one. The manifests are already in the container since the driver's store path is mounted, but loaders in FHS images only look in `/etc` and `/usr/share`, so a complete closure wouldn't change what they find. Happy to be corrected.
