From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Boot deadlock with udev and wait-for-nvidia-devices in 1.18.0
Date: Thu, 04 Dec 2025 16:05:43 +0000
Message-ID: <463645.c3612981776@nixpkgs.nixlore.dev>
In-Reply-To: <463645@nixpkgs.nixlore.dev>
References: <463645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463645#issuecomment-3612981776
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks [@codgician](https://github.com/codgician) for the report. I see. As you have identified, the trigger comes from
> 
> [nixpkgs/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix](https://github.com/NixOS/nixpkgs/blob/34dc0da4b8fbab153ecb12658060b7da555e0169/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix#L192)
> 
> Line 192 in [34dc0da](/NixOS/nixpkgs/commit/34dc0da4b8fbab153ecb12658060b7da555e0169)
> 
>          KERNEL=="nvidia", RUN+="${lib.getExe' config.systemd.package "systemctl"} restart nvidia-container-toolkit-cdi-generator.service'" 
> .
> I do wonder, does the following patch improve the situation for you?
> 
> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> index 55099dc4bffb..9f20b08f8b55 100644
> --- a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> +++ b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -189,7 +189,7 @@
>        ];
>  
>        services.udev.extraRules = ''
> -        KERNEL=="nvidia", RUN+="${lib.getExe' config.systemd.package "systemctl"} restart nvidia-container-toolkit-cdi-generator.service'"
> +        KERNEL=="nvidia", RUN+="${lib.getExe' config.systemd.package "systemctl"} --no-block restart nvidia-container-toolkit-cdi-generator.service'"
>        '';
>  
>        virtualisation = {
> Thanks a lot; if it does I will open a PR.

Yes, this improves the situation as the restart becomes non-blocking.
