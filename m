From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Thu, 18 Sep 2025 02:30:23 +0000
Message-ID: <433154.rc2357348315@nixpkgs.nixlore.dev>
In-Reply-To: <433154.patch.3c24952c6dba@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.patch.3c24952c6dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2357348315
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -697,17 +702,46 @@ in
> [...]
> +            serviceConfig = {
> +              EnvironmentFile = "-/etc/switch-root.conf";
> +              ExecStart = [
> +                ""
> +                ''systemctl --no-block switch-root /sysroot "''${NEW_INIT}"''
> +              ];
> +            };
> +          };

I don't understand why we replace `initrd-switch-root.service` and call `systemctl switch-root` ourselves, rather than just putting the logic in `initrd-nixos-activation.service` like we did before?
