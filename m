From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: add missing support to udev rules
Date: Thu, 08 Jan 2026 09:49:23 +0000
Message-ID: <477438.rc2671663187@nixpkgs.nixlore.dev>
In-Reply-To: <477438.patch.24d59497bbc1@nixpkgs.nixlore.dev>
References: <477438@nixpkgs.nixlore.dev> <477438.patch.24d59497bbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477438#discussion_r2671663187
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -104,8 +110,60 @@ stdenv'.mkDerivation rec {
> [...]
> +    install -m755 ../scripts/rs-enum.sh $libexec
> +    install -m755 ../scripts/rs_ipu6_d457_bind.sh $libexec
> +
> +    # Patch all shebangs.
> +    patchShebangs $libexec
> +
> +    substituteInPlace $libexec/usb-R200-in_udev \
> +      --replace '/usr/local/bin/usb-R200-in' $libexec/usb-R200-i

```suggestion
      --replace-fail '/usr/local/bin/usb-R200-in' $libexec/usb-R200-i
```
