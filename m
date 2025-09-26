From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: 1.52.1 -> 1.54.1
Date: Fri, 26 Sep 2025 01:23:46 +0000
Message-ID: <446121.rc2380639707@nixpkgs.nixlore.dev>
In-Reply-To: <446121.rc2380469745@nixpkgs.nixlore.dev>
References: <446121@nixpkgs.nixlore.dev> <446121.rc2380469745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446121#discussion_r2380639707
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

Yeah that's what I expected, hence why I was confused seeing a null check like that.
