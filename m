From: "pfernandes21" <pfernandes21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WiP: Add support for 4th gen NVSwitch
Date: Fri, 02 Oct 2026 16:26:00 +0000
Message-ID: <569456.rc4167679315@nixpkgs.nixlore.dev>
In-Reply-To: <569456.patch.353f375e4e1e@nixpkgs.nixlore.dev>
References: <569456@nixpkgs.nixlore.dev> <569456.patch.353f375e4e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569456#discussion_r4167679315
X-GitHub-Login: pfernandes21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -855,63 +1048,228 @@ in
> [...]
> +                nvlsmConf = nvlsmSettingsFormat.generate "nvlsm.conf" (
> +                  {
> +                    device_configuration_file = "${nvlsmPkg}/share/nvidia/nvlsm/device_configuration.conf";
> +                    plugin_options = "-grpc_mgr --config_file ${nvlsmPkg}/share/nvidia/nvlsm/grpc_mgr.conf";
> +                  }
> +                  // cfg.datacenter.nvswitch.settings
> +                );
> +                prepareNvlinkMgmtConfigs = pkgs.writeShellScript "prepare-nvlink-mgmt-configs" ''

If the InfiniBand devices aren't up yet when this script runs, it exits 1 and relies on `Restart=on-failure` to retry. That retry only restarts `nvidia-nvlsm`. Because `nvidia-fabricmanager` has `Requires=`/`After=` on it, systemd cancels fabric manager's start as soon as nvlsm's first attempt fails, and doesn't try again when nvlsm comes up later. You can end up with nvlsm running while fabric manager never started.

You can NVIDIA's own unit runs `nvidia-fabricmanager-start.sh` from the fabricmanager archive instead [Fabric Manager Service File](https://docs.nvidia.com/datacenter/tesla/fabric-manager-user-guide/index.html#fabric-manager-service-file). Its `--mode precheck` waits for the IB devices, and `--mode start` picks the port GUID, then starts nvlsm and fabric manager with `-g <guid>`.
