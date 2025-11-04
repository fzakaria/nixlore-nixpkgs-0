From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: wait for all device nodes to be present
Date: Tue, 04 Nov 2025 17:30:05 +0000
Message-ID: <452645.rc2491455254@nixpkgs.nixlore.dev>
In-Reply-To: <452645.rc2490761157@nixpkgs.nixlore.dev>
References: <452645@nixpkgs.nixlore.dev> <452645.rc2490761157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452645#discussion_r2491455254
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -289,11 +293,52 @@
>  
>        systemd.services.nvidia-container-toolkit-cdi-generator = {
>          description = "Container Device Interface (CDI) for Nvidia generator";
> +        requiredBy = lib.mkMerge [
> +          (lib.mkIf config.virtualisation.docker.enable [ "docker.service" ])
> +          (lib.mkIf config.virtualisation.podman.enable [ "podman.service" ])

+1, however if this does not impact evaluation too much I'd like to keep the unit as clean as possible
