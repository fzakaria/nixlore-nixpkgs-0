From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Thu, 09 Apr 2026 15:27:43 +0000
Message-ID: <447043.c4215429429@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-4215429429
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly related (sorry for appending to the PR again just because I am lazy): I also hit the "virtualization service (libvirt) is not active" issue and was able to resolve it by putting `libvirt-dbus` in `environment.systemPackages`. Relevant config:

```nix
{ pkgs, ... }:

{
  virtualisation.libvirtd.enable = true;
  virtualisation.libvirtd.dbus.enable = true;
  users.groups.libvirtd.members = [ "my-user-name" ];

  services.cockpit.enable = true;
  services.cockpit.plugins = with pkgs; [
    cockpit-machines # manager libvirt VMs
  ];
  services.cockpit.openFirewall = true;
  services.cockpit.allowed-origins = [ "*" ];
  environment.systemPackages = with pkgs; [
    libvirt-dbus
  ];
}
```
