From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: wait for all device nodes to be present
Date: Tue, 04 Nov 2025 14:28:58 +0000
Message-ID: <452645.rc2490746026@nixpkgs.nixlore.dev>
In-Reply-To: <452645.patch.f246b4444454@nixpkgs.nixlore.dev>
References: <452645@nixpkgs.nixlore.dev> <452645.patch.f246b4444454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452645#discussion_r2490746026
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -188,6 +188,10 @@
>          ])
>        ];
>  
> +      services.udev.extraRules = ''
> +        KERNEL=="nvidia", RUN+="${pkgs.systemd}/bin/systemctl restart nvidia-container-toolkit-cdi-generator.service'"

`getExe' config.systemd.package "systemctl"` to avoid pulling in multiple variants of systemd into the closure
