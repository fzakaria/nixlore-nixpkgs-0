From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: wait for all device nodes to be present
Date: Tue, 04 Nov 2025 17:30:25 +0000
Message-ID: <452645.rc2491456372@nixpkgs.nixlore.dev>
In-Reply-To: <452645.rc2490758677@nixpkgs.nixlore.dev>
References: <452645@nixpkgs.nixlore.dev> <452645.rc2490758677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452645#discussion_r2491456372
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -289,11 +293,52 @@
> [...]
> +          (lib.mkIf config.virtualisation.podman.enable [ "podman.service" ])
> +        ];
>          wantedBy = [ "multi-user.target" ];
> -        after = [ "systemd-udev-settle.service" ];
>          serviceConfig = {
>            RuntimeDirectory = "cdi";
>            RemainAfterExit = true;
> +          ExecStartPre = pkgs.writeShellScript "wait-for-nvidia-devices" ''

That's an interesting point thanks, I'll check and report back
