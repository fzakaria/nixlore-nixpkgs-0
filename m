From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: add support for loading deviceTree
Date: Wed, 22 Oct 2025 06:38:31 +0000
Message-ID: <446563.rc2450590836@nixpkgs.nixlore.dev>
In-Reply-To: <446563.rc2429648309@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev> <446563.rc2429648309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563#discussion_r2450590836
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

@cole-h

Do we still argue that the migration from `org.nixos.systemd-boot.devicetree` to `org.nixos.bootspec.v2.devicetree` migth (or not) be a problem
```
nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py

bootspec_json.get('org.nixos.systemd-boot', {}) -> bootspec_json.get('org.nixos.bootspec.v2', {}) 
```

I think this simple migration will drop backward compatibility with old generation that use  `org.nixos.systemd-boot.devicetree`. (So we have to use fallback logical for a while)

What do you think about the right way to push this pr forward. also ping @jmbaur for suggestion.
