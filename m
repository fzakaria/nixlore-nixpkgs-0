From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nvidia: add suspend-then-hibernate systemd service
Date: Sun, 09 Nov 2025 09:22:32 +0000
Message-ID: <440422.rc2507762475@nixpkgs.nixlore.dev>
In-Reply-To: <440422.patch.653bb068a136@nixpkgs.nixlore.dev>
References: <440422@nixpkgs.nixlore.dev> <440422.patch.653bb068a136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440422#discussion_r2507762475
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -594,15 +594,29 @@ in
> [...]
>                  nvidia-suspend = nvidiaService "suspend";
>                  nvidia-hibernate = nvidiaService "hibernate";
> +                nvidia-hybrid-sleep = (nvidiaService "hibernate") // {
> +                  description = "NVIDIA system hybrid-sleep actions";
> +                  before = [ "systemd-hybrid-sleep.service" ];
> +                  requiredBy = [ "systemd-hybrid-sleep.service" ];
> +                };
> +                nvidia-suspend-then-hibernate = (nvidiaService "suspend") // {

upstream driver unit has additional ExecStart directive for `nvidia-sleep.sh "is-suspend-then-hibernate-supported"`

https://github.com/user-attachments/assets/bd45e993-cada-480a-ad7b-05813697be2f
