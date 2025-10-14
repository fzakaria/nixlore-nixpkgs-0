From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: add support for loading deviceTree
Date: Tue, 14 Oct 2025 16:57:28 +0000
Message-ID: <446563.rc2429861562@nixpkgs.nixlore.dev>
In-Reply-To: <446563.rc2429648309@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev> <446563.rc2429648309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563#discussion_r2429861562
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

Seeking other bootspec field other than "org.nixos.bootspec.v2" will make it hard for users to migrate their legacy configuration when we switch to bootspec v2.
