From: "rake5k" <rake5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: Init at 0.2.2
Date: Mon, 18 Aug 2025 11:14:28 +0000
Message-ID: <434560.rc2282099737@nixpkgs.nixlore.dev>
In-Reply-To: <434560.rc2281945287@nixpkgs.nixlore.dev>
References: <434560@nixpkgs.nixlore.dev> <434560.rc2281945287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434560#discussion_r2282099737
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    mkdir -p $out/lib/udev/rules.d
> +    mkdir -p $out/${moduledir}
> +    substituteInPlace Makefile --replace "/etc/udev/rules.d" "$out/lib/udev/rules.d"
> +    substituteInPlace fanatec.rules --replace "/usr/bin/evdev-joystick" "${linuxConsoleTools}/bin/evdev-joystick" --replace "/bin/sh" "${stdenv.shell}"
> +    sed -i '/depmod/d' Makefile
> +  '';
> +
> +  makeFlags = [

Thank you for the hint, I didn't know this before. I prepended the `kernelModuleMakeFlags` like it is in other packages - I hope it is correct this way. Please let me know if you meant it some other way round.
