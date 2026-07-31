From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: find the driver's graphics configs
Date: Fri, 31 Jul 2026 20:18:28 +0000
Message-ID: <539636.rc3693133064@nixpkgs.nixlore.dev>
In-Reply-To: <539636@nixpkgs.nixlore.dev>
References: <539636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539636#discussion_r3693133064
X-GitHub-Login: SomeoneSerge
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

Why at `/usr/...`, and are we certain the original problem is not solved by finishing the `exportReferencesGraph` TODO item?
