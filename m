From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: add support for loading deviceTree
Date: Tue, 14 Oct 2025 17:21:56 +0000
Message-ID: <446563.rc2429924235@nixpkgs.nixlore.dev>
In-Reply-To: <446563.rc2429648309@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev> <446563.rc2429648309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563#discussion_r2429924235
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
> @@ -35,6 +35,9 @@ let
>                }
>                // lib.optionalAttrs hasAtLeastOneInitrdSecret {
>                  initrdSecrets = "${config.system.build.initialRamdiskSecretAppender}/bin/append-initrd-secrets";
> +              }

See also how systemd-boot approached this:

https://github.com/NixOS/nixpkgs/blob/a057b449cf41e5ee30ca89626530f947f483a31a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L149-L154

https://github.com/NixOS/nixpkgs/blob/facc9af2e0e7d192c401297bcf004eb2b63b1996/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix#L625-L628
