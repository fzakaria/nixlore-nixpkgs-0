From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth: refresh
Date: Wed, 22 Oct 2025 16:04:44 +0000
Message-ID: <454358.rc2452604306@nixpkgs.nixlore.dev>
In-Reply-To: <454358.patch.6e1fb5d6b26c@nixpkgs.nixlore.dev>
References: <454358@nixpkgs.nixlore.dev> <454358.patch.6e1fb5d6b26c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454358#discussion_r2452604306
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -200,13 +220,13 @@ in
> [...]
> -      extraBin.plymouth = "${plymouth}/bin/plymouth"; # for the recovery shell
> +      extraBin.plymouth = "${cfg.package}/bin/plymouth"; # for the recovery shell
>        storePaths = [
> -        "${lib.getBin config.boot.initrd.systemd.package}/bin/systemd-tty-ask-password-agent"
> -        "${plymouth}/bin/plymouthd"
> -        "${plymouth}/sbin/plymouthd"
> +        "${getBin config.boot.initrd.systemd.package}/bin/systemd-tty-ask-password-agent"
> +        "${cfg.package}/bin/plymouthd"

Why are both the bin/plymouthd and sbin/plymouthd paths included? Do we need both?
