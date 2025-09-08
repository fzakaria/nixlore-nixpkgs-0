From: "wetisobe" <wetisobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.tuxedo-drivers: 4.14.0 -> 4.15.4
Date: Mon, 08 Sep 2025 09:59:19 +0000
Message-ID: <441147.c3265530413@nixpkgs.nixlore.dev>
In-Reply-To: <441147@nixpkgs.nixlore.dev>
References: <441147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441147#issuecomment-3265530413
X-GitHub-Login: wetisobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did run `nixpkgs-review` and it shows that the target does not build for kernel version `5.15.191` and `5.10.242` (just as in #416602 ). Since that PR got merged I do not think this is relevant.
Other kernel-versions do build but I seem to have made some beginner-style mistake as `nixpkgs-review` fails after successful builds with:
```
error: builder for '/nix/store/417j7n6va2kpsk0yac7jdah6gmbwk2rm-tuxedo-drivers-6.1.150-4.15.4.drv' failed with exit code 2;
       last 25 log lines:
       >   INSTALL /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_nb05/tuxedo_nb05_ec.ko
       >   XZ      /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_nb05/tuxedo_nb05_ec.ko.xz
       >   INSTALL /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_nb05/tuxedo_nb05_fan_control.ko
       >   XZ      /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_nb05/tuxedo_nb05_fan_control.ko.xz
       >   INSTALL /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_nb05/tuxedo_nb05_kbd_backlight.ko
       >   XZ      /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_nb05/tuxedo_nb05_kbd_backlight.ko.xz
       >   INSTALL /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_nb05/tuxedo_nb05_keyboard.ko
       >   XZ      /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_nb05/tuxedo_nb05_keyboard.ko.xz
       >   INSTALL /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_nb05/tuxedo_nb05_power_profiles.ko
       >   XZ      /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_nb05/tuxedo_nb05_power_profiles.ko.xz
       >   INSTALL /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_nb05/tuxedo_nb05_sensors.ko
       >   XZ      /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_nb05/tuxedo_nb05_sensors.ko.xz
       >   INSTALL /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_tuxi/tuxedo_tuxi_fan_control.ko
       >   XZ      /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_tuxi/tuxedo_tuxi_fan_control.ko.xz
       >   INSTALL /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_tuxi/tuxi_acpi.ko
       >   XZ      /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/tuxedo_tuxi/tuxi_acpi.ko.xz
       >   INSTALL /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/uniwill_wmi.ko
       >   XZ      /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150/extra/src/uniwill_wmi.ko.xz
       >   DEPMOD  /nix/store/l3dx5n94k272l3f7yy1s6k8waqf4hzds-tuxedo-drivers-6.1.150-4.15.4/lib/modules/6.1.150
       > Warning: modules_install: missing 'System.map' file. Skipping depmod.
       > make[1]: Leaving directory '/nix/store/fm31rl3q6j3qijvj5nixw9db679nv6px-linux-6.1.150-dev/lib/modules/6.1.150/build'
       > cp -r etc usr /
       > cp: cannot create directory '/etc/modprobe.d': Permission denied
       > cp: cannot create directory '/usr': Permission denied
       > make: *** [Makefile:33: install] Error 1
```

It seems though, the module builds correctly with all kernels > 6.0 in my local tests.
