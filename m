From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/amazon-image: size the image to its contents and record how to register it
Date: Sun, 22 Nov 2026 13:37:40 +0000
Message-ID: <589731.rc4658326340@nixpkgs.nixlore.dev>
In-Reply-To: <589731.patch.2ea0dfe5723b@nixpkgs.nixlore.dev>
References: <589731@nixpkgs.nixlore.dev> <589731.patch.2ea0dfe5723b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589731#discussion_r4658326340
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -255,6 +402,17 @@ in
>          assertion = systemdBoot || limine.enable;
>          message = "The Amazon image boots with systemd-boot or Limine.";
>        }
> +      {
> +        assertion = cfg.registerImage.TpmSupport != null -> bootMode == "uefi";

This is not true as far as I know. Also works with uefi-preferred?
