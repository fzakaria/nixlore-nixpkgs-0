From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/boot: add boot.loader.efi.firmwareTimeout option
Date: Sun, 29 Mar 2026 19:40:31 +0000
Message-ID: <504257.rc3006676862@nixpkgs.nixlore.dev>
In-Reply-To: <504257.patch.a63691bc6499@nixpkgs.nixlore.dev>
References: <504257@nixpkgs.nixlore.dev> <504257.patch.a63691bc6499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504257#discussion_r3006676862
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/efi.nix b/nixos/modules/system/boot/loader/efi.nix
> @@ -13,5 +16,61 @@
> [...]
> +            if [ "$current" != "$desired" ]; then
> +              echo "setting EFI firmware timeout to ''${desired}s (was: ''${current}s)"
> +              lo=$(printf '%02x' $((desired & 0xFF)))
> +              hi=$(printf '%02x' $(((desired >> 8) & 0xFF)))
> +              # efivarfs marks files immutable to prevent accidental rm; clear it for write
> +              ${pkgs.e2fsprogs}/bin/chattr -i "$efivar"
> +              # Write: attributes (NV|BS|RT = 0x07) + uint16 LE timeout value
> +              printf "\x07\x00\x00\x00\x''${lo}\x''${hi}" > "$efivar"

Possibly we can use `efibootmgr -t ${toString cfg.firmwareTimeout}` instead of writing the efivarfs modification ourselves. I estimated the footprint to be about ~500KB, so probably better to just do what we're doing here IMO
