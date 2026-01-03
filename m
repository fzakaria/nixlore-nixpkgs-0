From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: Add support for passing credentials
Date: Sat, 03 Jan 2026 09:39:36 +0000
Message-ID: <435886.rc2658827335@nixpkgs.nixlore.dev>
In-Reply-To: <435886.rc2658825672@nixpkgs.nixlore.dev>
References: <435886@nixpkgs.nixlore.dev> <435886.rc2658825672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435886#discussion_r2658827335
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

https://systemd.io/CREDENTIALS/ claims it's "much faster".

But idk if we really care. We do want it to be configurable so that we test the code path but for most purposes fw_cfg is probably fine?
