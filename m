From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: add support for loading deviceTree
Date: Tue, 14 Oct 2025 17:40:09 +0000
Message-ID: <446563.rc2429971014@nixpkgs.nixlore.dev>
In-Reply-To: <446563.rc2429648309@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev> <446563.rc2429648309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563#discussion_r2429971014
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

Just FWIW, I don't think that migration will be a problem. Do you expect these generators to run on mismatched Nixpkgs versions (i.e. the system was created with a Nixpkgs with v2 of bootspec, but the generator only understands v1+this extension)? Because I don't.

I'm imagining that this will not be a problem -- new generations get the new v2 bootspec document, and the new boot generators will understand the new documents at that point. Old generations keep their previous document, and will continue using the old Nixpkgs generators that understand their document.

Or am I mistaken?
