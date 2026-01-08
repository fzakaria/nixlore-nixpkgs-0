From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: add missing support to udev rules
Date: Thu, 08 Jan 2026 09:49:50 +0000
Message-ID: <477438.rc2671664681@nixpkgs.nixlore.dev>
In-Reply-To: <477438.patch.24d59497bbc1@nixpkgs.nixlore.dev>
References: <477438@nixpkgs.nixlore.dev> <477438.patch.24d59497bbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477438#discussion_r2671664681
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -104,8 +110,60 @@ stdenv'.mkDerivation rec {
> [...]
> +    # Patch all shebangs.
> +    patchShebangs $libexec
> +
> +    substituteInPlace $libexec/usb-R200-in_udev \
> +      --replace '/usr/local/bin/usb-R200-in' $libexec/usb-R200-i
> +
> +    substituteInPlace $libexec/usb-R200-in \
> +      --replace 'lockdir="/dswork.lock"' 'lockdir="/run/lock/dswork.lock"'

```suggestion
      --replace-fail 'lockdir="/dswork.lock"' 'lockdir="/run/lock/dswork.lock"'
```
