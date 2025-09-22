From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Mon, 22 Sep 2025 02:32:28 +0000
Message-ID: <443520.rc2366579880@nixpkgs.nixlore.dev>
In-Reply-To: <443520.patch.6e16b6370e7f@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev> <443520.patch.6e16b6370e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#discussion_r2366579880
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/aic8800/default.nix b/pkgs/os-specific/linux/aic8800/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +    runHook postPatch
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    find . -name "*.ko" -exec install {} -Dm444 -v -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/aic8800 \;

USB and SDIO has conflicting modules with same name. We renamed them with [`dkms.conf`](https://github.com/radxa-pkg/aic8800/blob/main/debian/aic8800-sdio-dkms.dkms#L18), but this looks like one will be overwritten by another.
