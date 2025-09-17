From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Wed, 17 Sep 2025 21:20:37 +0000
Message-ID: <433154.rc2356815791@nixpkgs.nixlore.dev>
In-Reply-To: <433154.rc2356689111@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.rc2356689111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2356815791
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
> @@ -144,36 +144,19 @@
> [...]
> -              ];
> -              after = [
> -                config.boot.initrd.systemd.services.initrd-find-nixos-closure.name
> -              ];
>                before = [ "shutdown.target" ];
>                conflicts = [ "shutdown.target" ];
>                requiredBy = [ "initrd.target" ];
> +              path = [ config.system.nixos-init.package ];

It needs this for chroot-realpath to be on PATH.
