From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: wait for all device nodes to be present
Date: Sat, 15 Nov 2025 15:47:15 +0000
Message-ID: <452645.rc2529966309@nixpkgs.nixlore.dev>
In-Reply-To: <452645.rc2490758677@nixpkgs.nixlore.dev>
References: <452645@nixpkgs.nixlore.dev> <452645.rc2490758677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452645#discussion_r2529966309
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

@SomeoneSerge sorry, I didn't have the time to look into this until now. If I understood your suggestion correctly, they are not equivalent. As far as I understand, `ConditionPathExistsGlob=/dev/nvidia*` -- or `systemd.paths."...".pathConfig.PathExistsGlob`, -- would match with at least one device; however the wait script in this PR looks for as many nvidia devices in `/dev` as there are in `/proc/driver/nvidia/gpus`, which is a little different.
