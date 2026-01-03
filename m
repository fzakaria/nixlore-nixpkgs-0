From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: Add support for passing credentials
Date: Sat, 03 Jan 2026 09:35:08 +0000
Message-ID: <435886.rc2658825672@nixpkgs.nixlore.dev>
In-Reply-To: <435886.patch.b44f36a96d72@nixpkgs.nixlore.dev>
References: <435886@nixpkgs.nixlore.dev> <435886.patch.b44f36a96d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435886#discussion_r2658825672
X-GitHub-Login: flokli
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

Is smbios so much better that we want to use it for x86_64 by default? Or could both just use fw_cfg?
