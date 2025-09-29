From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Mon, 29 Sep 2025 14:59:55 +0000
Message-ID: <447043.c3347492977@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3347492977
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait, I totally forgot to package `libvirt-dbus`. In my config I had a derivation and set it up for the longest time as part of every machine that runs `libvirt` so I forgot about it.

`cockpit-machines` will call out to `libvirt` using `org.libvirt` D-Bus API. So technically it's not really a dependency of the package, as it doesn't link against it nor use it directly at all, and any program can provide that API, but in practice only `libvirt-dbus` provides it at runtime. I just made a PR for it: https://github.com/NixOS/nixpkgs/pull/447197

Example config that should make all the plugins work, try it and let me know how it goes:

```nix
{ pkgs, ... }:

{
  users = {
    users.libvirtdbus = {
      isSystemUser = true;
      group = "libvirtdbus";
      description = "Libvirt D-Bus bridge";
    };
    groups.libvirtdbus = { };
  };

  systemd.packages = [ pkgs.libvirt-dbus ];

  environment.systemPackages = with pkgs; [
    libvirt-dbus
    cockpit-files
    cockpit-machines
    cockpit-podman
  ];

  services.cockpit = {
    enable = true;
    openFirewall = true;
    allowed-origins = [ "*" ];
  };

  virtualisation = {
    containers.enable = true;
    podman.enable = true;
    libvirtd.enable = true;
  };
}
```
