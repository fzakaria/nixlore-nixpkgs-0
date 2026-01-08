From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: add missing support to udev rules
Date: Thu, 08 Jan 2026 09:34:48 +0000
Message-ID: <477438.rc2671613962@nixpkgs.nixlore.dev>
In-Reply-To: <477438.patch.24d59497bbc1@nixpkgs.nixlore.dev>
References: <477438@nixpkgs.nixlore.dev> <477438.patch.24d59497bbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477438#discussion_r2671613962
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -104,8 +110,60 @@ stdenv'.mkDerivation rec {
> [...]
> +          gawk
> +        ]
> +      }
> +
> +    # Replace plugdev group with uaccess tag for modern systemd behavior
> +    substituteInPlace $out/lib/udev/rules.d/99-realsense-libusb.rules \
> +      --replace 'GROUP:="plugdev"' 'TAG+="uaccess"' \
> +      --replace '/usr/local/bin/usb-R200-in_udev' $libexec/usb-R200-in_udev

```suggestion
      --replace-fail 'GROUP:="plugdev"' 'TAG+="uaccess"' \
      --replace-fail '/usr/local/bin/usb-R200-in_udev' $libexec/usb-R200-in_udev
```
