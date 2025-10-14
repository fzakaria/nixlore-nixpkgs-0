From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: add support for loading deviceTree
Date: Tue, 14 Oct 2025 15:42:55 +0000
Message-ID: <446563.rc2429648309@nixpkgs.nixlore.dev>
In-Reply-To: <446563.r3336333887@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev> <446563.r3336333887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563#discussion_r2429648309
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

This (`devicetree`) is not a field in the V1 bootspec specification (https://github.com/NixOS/rfcs/blob/master/rfcs/0125-bootspec.md#bootspec-format-v1), so it should not be under the versioned `org.nixos.bootspec.v1` key.

This should probably be an extension instead, or proposed as part of a V2 format of bootspec (there is an existing RFC for this at https://github.com/NixOS/rfcs/pull/165).
