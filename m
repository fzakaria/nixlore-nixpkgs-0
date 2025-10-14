From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: add support for loading deviceTree
Date: Tue, 14 Oct 2025 17:15:42 +0000
Message-ID: <446563.rc2429908659@nixpkgs.nixlore.dev>
In-Reply-To: <446563.rc2429648309@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev> <446563.rc2429648309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563#discussion_r2429908659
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

I don't understand what you mean by "migrate their legacy configuration" -- old generations will have an extension for the `devicetree` (since it's not part of v1, and v2 has not been merged yet), and everything from Nixpkgs will understand it because it will be the same Nixpkgs revision that generated the boot.json with the extension for `devicetree`.

New generations (once v2 is merged) will have the `"org.nixos.bootspec.v2".devicetree` key accessible, and Nixpkgs will understand that at that point.

Additionally, there exists a `synthesize` tool whose job is to go from "no bootspec" or "bootspec vX" to "bootspec v(X+Y)" for the purposes of these bootloader generators, see: https://github.com/NixOS/nixpkgs/blob/a057b449cf41e5ee30ca89626530f947f483a31a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L135

It will be updated for bootspec v2 once bootspec v2 merges.

---

All that, in addition to the fact that this is exactly what extensions were intended for, makes me feel very strongly that this PR should either: 1) not use the bootspec document and pass the device tree in to the bootloader generators some other way; or 2) create an extension for it that does not abuse the versioned `org.nixos.bootspec.vX` namespace and access it that way.
