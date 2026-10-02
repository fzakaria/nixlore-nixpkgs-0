From: "pfernandes21" <pfernandes21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WiP: Add support for 4th gen NVSwitch
Date: Fri, 02 Oct 2026 16:40:32 +0000
Message-ID: <569456.rc4167791367@nixpkgs.nixlore.dev>
In-Reply-To: <569456.patch.353f375e4e1e@nixpkgs.nixlore.dev>
References: <569456@nixpkgs.nixlore.dev> <569456.patch.353f375e4e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569456#discussion_r4167791367
X-GitHub-Login: pfernandes21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -85,6 +88,196 @@ in
> [...]
> +        <https://docs.nvidia.com/datacenter/tesla/fabric-manager-user-guide/>
> +        Chapters: "Systems Using Fourth Generation NVSwitches" and
> +        "Getting Started with NVLink Subnet Manager".
> +      '';
> +
> +      datacenter.nvswitch.settings = lib.mkOption {
> +        type = nvlsmSettingsFormat.type;
> +        default = {

These defaults copy the `nvlsm.conf` from nvlsm 2025.06.11, and NVIDIA already changed that file in 2025.10.12. It dropped `sweep_interval` and `force_heavy_sweep_window` and added `packet_life_time 0x13`. Should we use the `nvlsm.conf` that ships in the package instead, with `settings` empty by default and used only for user overrides?
