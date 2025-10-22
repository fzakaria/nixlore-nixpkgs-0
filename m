From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: add support for loading deviceTree
Date: Wed, 22 Oct 2025 20:46:05 +0000
Message-ID: <446563.rc2453313675@nixpkgs.nixlore.dev>
In-Reply-To: <446563.rc2429648309@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev> <446563.rc2429648309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563#discussion_r2453313675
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

For systemd-boot, I think it's probably not a problem because each boot entry can be generated individually.

I forgot about the grub "quirk" where it has to generate all the boot options every time (ugh).

That said, it sounds like it would probably be best to add an `org.nixos.grub.deviceTree` extension to the bootspec. Once v2 is adopted, then grub can use `org.nixos.bootspec.v2.devicetree` (or whatever it ends up being) if it exists, or `org.nixos.grub.deviceTree` if that doesn't exist. We'd keep generating `org.nixos.grub.deviceTree`, at least for a release or two.

This approach should keep everything working even once v2 is adopted.
