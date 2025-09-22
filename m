From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/config/console.nix: feature suggestion: console.enable = "serial"
Date: Mon, 22 Sep 2025 17:44:07 +0000
Message-ID: <445286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445286
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's pretty common for servers to be wired up with _only_ a serial console.  You can get a login prompt to show up on that serial console with `boot.kernelParams = [ "console=ttyS0" ]`, but the system will configure framebuffer-backed virtual consoles anyway, even though they're completely inaccessible.  This means your store will have to include all the *software* for setting up the virtual consoles (`kbd`, etc).  If you set `console.enable = false`, then all that unnecessary software is suppressed, but also you _don't_ get a login prompt on the serial console.

I'd like to request a mode, perhaps spelled `console.enable = "serial"`, in which the system doesn't configure framebuffer virtual consoles or pull in the software needed to do so, but it _does_ put a login prompt on the serial console. This module shows basically how to accomplish this, although obviously it would need to be properly integrated with the existing console and getty modules:

```nix
{ config, lib, pkgs, ... }:
{
  # Get the official console modules out of our way as much as possible.
  console.enable = false;

  # Tell the kernel to put the console exclusively on ttyS0.
  # Suppress all attempts to set up virtual consoles.
  boot.kernelParams = [
    "console=ttyS0,115200n8"
    "systemd.mask=systemd-vconsole-setup.service"
  ];

  # Enable the getty targets and the serial-getty service template,
  # but not any of the other getty service templates.
  systemd.additionalUpstreamSystemUnits = [
    "getty.target"
    "getty-pre.target"
    "serial-getty@.service"
  ];

  # The upstream ExecStart would be fine except that it hardcodes
  # /sbin/agetty and (implicitly) /bin/login.  This replicates the
  # entire thing because I don't feel like trying to find a more
  # elegant way to handle it.  Note that the last argument, "${TERM}",
  # needs to *not* be shell quoted.
  systemd.services."serial-getty@" = {
    restartIfChanged = false;
    serviceConfig.ExecStart = [
      # instead of the default,
      ""
      # use this:
      ((lib.escapeShellArgs [
        (lib.getExe' pkgs.util-linux "agetty")
        "--login-program"
        (lib.getExe' pkgs.shadow "login")
        "-o" "-- \\\\u"
        "--noreset" "--noclear" "--keep-baud" "115200,57600,38400,9600"
        "--" "-"
      ]) + " \${TERM}")
    ];
  };
}
```

Note that `systemd.mask=systemd-vconsole-setup.service` on the kernel command line isn't perfect, you still get (harmless) errors like this in the journal:

```none
Sep 22 17:17:48 tinka (udev-worker)[110]: vtcon0: Process '/nix/store/d84f8nm2na5cr53m4jk0qk2mj7lgr9fx-systemd-257.9/bin/systemctl --no-block restart systemd-vconsole-setup.service' failed with exit code 5.
Sep 22 17:17:51 tinka (udev-worker)[386]: vtcon0: Process '/nix/store/d84f8nm2na5cr53m4jk0qk2mj7lgr9fx-systemd-257.9/bin/systemctl --no-block restart systemd-vconsole-setup.service' failed with exit code 1.
```

The _proper_ way to address this would be to not install `${pkgs.systemd}/lib/udev/rules.d/90-vconsole.rules` in this mode, neither in the main system nor in the initrd; but I don't know how to do that from a local module.

----

Related to, but not the same as, #84105 and #312452.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445286
