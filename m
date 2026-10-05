From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WiP: Add support for 4th gen NVSwitch
Date: Mon, 05 Oct 2026 09:29:32 +0000
Message-ID: <569456.rc4182523835@nixpkgs.nixlore.dev>
In-Reply-To: <569456.rc4167679315@nixpkgs.nixlore.dev>
References: <569456@nixpkgs.nixlore.dev> <569456.rc4167679315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569456#discussion_r4182523835
X-GitHub-Login: sheepforce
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

That is much better, yes. Switched to that version.
