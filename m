From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WiP: Add support for 4th gen NVSwitch
Date: Mon, 05 Oct 2026 09:30:06 +0000
Message-ID: <569456.rc4182528348@nixpkgs.nixlore.dev>
In-Reply-To: <569456.rc4167719981@nixpkgs.nixlore.dev>
References: <569456@nixpkgs.nixlore.dev> <569456.rc4167719981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569456#discussion_r4182528348
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -855,63 +1048,228 @@ in
> [...]
> +                    unitConfig = {
> +                      After = [ "nvidia-nvlsm.service" ];
> +                      Requires = [ "nvidia-nvlsm.service" ];
> +                    };
> +                    serviceConfig = {
> +                      TimeoutStartSec = lib.mkForce 720;
> +                      ExecStart = lib.mkForce "${lib.getExe nvidia_x11.fabricmanager} -c /run/nvidia-fabricmanager/fabricmanager.conf";
> +                      SuccessExitStatus = [ 1 ];

Changed that by switching to nvidia's startup script.
