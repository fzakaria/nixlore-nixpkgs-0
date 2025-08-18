From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: Init at 0.2.2
Date: Mon, 18 Aug 2025 01:48:34 +0000
Message-ID: <434560.rc2281134831@nixpkgs.nixlore.dev>
In-Reply-To: <434560.patch.0faf4787f665@nixpkgs.nixlore.dev>
References: <434560@nixpkgs.nixlore.dev> <434560.patch.0faf4787f665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434560#discussion_r2281134831
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  patchPhase = ''
> +    mkdir -p $out/lib/udev/rules.d
> +    mkdir -p $out/${moduledir}
> +    substituteInPlace Makefile --replace "/etc/udev/rules.d" "$out/lib/udev/rules.d"
> +    substituteInPlace fanatec.rules --replace "/usr/bin/evdev-joystick" "${linuxConsoleTools}/bin/evdev-joystick" --replace "/bin/sh" "${stdenv.shell}"
> +    sed -i '/depmod/d' Makefile

```suggestion
    mkdir -p $out/{lib/udev/rules.d,${moduleDir}}

    sed -i '/depmod/d' Makefile
    substituteInPlace Makefile
      --replace-fail '/etc/udev/rules.d' '$out/lib/udev/rules.d'

    substituteInPlace fanatec.rules
      --replace-fail '/usr/bin/evdev-joystick' '${linuxConsoleTools}/bin/evdev-joystick'
      --replace-fail '/bin/sh' '${stdenv.shell}'
```

Cleanup: `--replace` is deprecated, use `--replace-fail`instead.
