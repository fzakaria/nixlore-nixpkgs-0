From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nvidia: add suspend-then-hibernate systemd service
Date: Sun, 09 Nov 2025 09:26:40 +0000
Message-ID: <440422.rc2507771696@nixpkgs.nixlore.dev>
In-Reply-To: <440422.patch.653bb068a136@nixpkgs.nixlore.dev>
References: <440422@nixpkgs.nixlore.dev> <440422.patch.653bb068a136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440422#discussion_r2507771696
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -594,15 +594,29 @@ in
>                (lib.mkIf cfg.powerManagement.enable {
>                  nvidia-suspend = nvidiaService "suspend";
>                  nvidia-hibernate = nvidiaService "hibernate";
> +                nvidia-hybrid-sleep = (nvidiaService "hibernate") // {

Can you justify this service? It is not present in the upstream driver 

https://download.nvidia.com/XFree86/Linux-x86_64/550.142/README/powermanagement.html
