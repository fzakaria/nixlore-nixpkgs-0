From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: add option to restart when config changes
Date: Thu, 06 Aug 2026 20:08:24 +0000
Message-ID: <549706.c5208797053@nixpkgs.nixlore.dev>
In-Reply-To: <549706@nixpkgs.nixlore.dev>
References: <549706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549706#issuecomment-5208797053
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put those behind a new `restartOnConfigChange` option, so people can opt-in to config changes restarting the services. Also documented individual options where a service restart is needed.

Note that (regardless of this PR), `systemd.user.services.pipewire.restartIfChanged` evaluates to `true`, which means a package update can restart the pipewire service. Just to double check, is this the expected behaviour? Personally on graphical systems after a staging next merge I only boot into the new generation to avoid problems (which I had months ago with switch, some services failed to restart but worked after reboot). Here's how I tested:

Test package update restarting service
- change the package in some way:
```nix
  services.pipewire.package = pkgs.pipewire.overrideAttrs {
    postFixup = "echo test";
  };
```
- switch to config, in the log the service is said to be restarted, and it's actually restarted (without having to change `stopIfChanged` to `false`)
```console
reloading user units for gep...
stopping the following user units: pipewire.service, pipewire.socket
reloading the following user units: dbus-broker.service
starting the following user units: pipewire.socket
restarting the following user units: nixos-activation.service
restarting sysinit-reactivation.target
reloading the following units: dbus-broker.service
restarting the following units: systemd-udevd.service
starting the following units: accounts-daemon.service, polkit.service
```
