From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: add support for loading deviceTree
Date: Tue, 14 Oct 2025 17:26:50 +0000
Message-ID: <446563.rc2429939328@nixpkgs.nixlore.dev>
In-Reply-To: <446563.rc2429648309@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev> <446563.rc2429648309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563#discussion_r2429939328
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
> @@ -35,6 +35,9 @@ let
>                }
>                // lib.optionalAttrs hasAtLeastOneInitrdSecret {
>                  initrdSecrets = "${config.system.build.initialRamdiskSecretAppender}/bin/append-initrd-secrets";
> +              }

> I don't understand what you mean by "migrate their legacy configuration"

I mean: if i choose other extension (e.g.  "org.nixos.systemd-boot".deviceTree) as a temporary solution to store deviceTree information. Then it will be painfull when we migrate systemd-boot generation script to use the new "org.nixos.bootspec.v2".deviceTree key. You mentioned `synthesize` tool, this sounds like exacty the tool that help us migrate bootspec v1 to bootspec v2.
