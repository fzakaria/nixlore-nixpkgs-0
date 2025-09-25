From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: 1.52.1 -> 1.54.1
Date: Thu, 25 Sep 2025 22:42:02 +0000
Message-ID: <446121.rc2380469745@nixpkgs.nixlore.dev>
In-Reply-To: <446121.patch.274561cd1057@nixpkgs.nixlore.dev>
References: <446121@nixpkgs.nixlore.dev> <446121.patch.274561cd1057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446121#discussion_r2380469745
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
> @@ -52,19 +52,22 @@
>    systemd,
>    udev,
>    udevCheckHook,
> +  libnvme,
>    withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
> +  # NBFT (NVMe Boot Firmware Table) support
> +  withNbft ? libnvme != null,

How does this work? Does `callPackage` _ever_ pass a `null` for `libnvme`?
