From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: Add support for passing credentials
Date: Sat, 03 Jan 2026 09:40:26 +0000
Message-ID: <435886.rc2658827691@nixpkgs.nixlore.dev>
In-Reply-To: <435886.rc2658825672@nixpkgs.nixlore.dev>
References: <435886@nixpkgs.nixlore.dev> <435886.rc2658825672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435886#discussion_r2658827691
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1143,6 +1143,81 @@ in
> [...]
> +          {
> +            options = {
> +              mechanism = lib.mkOption {
> +                type = lib.types.enum [
> +                  "fw_cfg"
> +                  "smbios"
> +                ];
> +                default = if pkgs.stdenv.hostPlatform.isx86 then "smbios" else "fw_cfg";

> Passing credentials via the SMBIOS mechanism is typically preferable over fw_cfg since it is faster and less specific to the chosen VMM implementation. Moreover, fw_cfg has a 55 character limitation on names passed that way. So some settings may not fit.
