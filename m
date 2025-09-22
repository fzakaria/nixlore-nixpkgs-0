From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Mon, 22 Sep 2025 22:39:51 +0000
Message-ID: <433154.rc2370463621@nixpkgs.nixlore.dev>
In-Reply-To: <433154.rc2357348315@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.rc2357348315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2370463621
X-GitHub-Login: nikstur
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

I would appreciate if we can merge as is. When you come up with a use-case where this is necessary I'm happy to review and change it then.
