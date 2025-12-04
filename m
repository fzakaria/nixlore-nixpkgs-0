From: "MrSom3body" <MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nvidia: add suspend-then-hibernate systemd service
Date: Thu, 04 Dec 2025 15:17:33 +0000
Message-ID: <440422.rc2589493328@nixpkgs.nixlore.dev>
In-Reply-To: <440422.rc2507771696@nixpkgs.nixlore.dev>
References: <440422@nixpkgs.nixlore.dev> <440422.rc2507771696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440422#discussion_r2589493328
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -594,15 +594,29 @@ in
>                (lib.mkIf cfg.powerManagement.enable {
>                  nvidia-suspend = nvidiaService "suspend";
>                  nvidia-hibernate = nvidiaService "hibernate";
> +                nvidia-hybrid-sleep = (nvidiaService "hibernate") // {

I didn't completely read through [this comment](https://forums.developer.nvidia.com/t/issues-resuming-from-hybrid-sleep/140369/10) 😅
