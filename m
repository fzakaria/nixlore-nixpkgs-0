From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/refind-install: install config file into /boot/EFI too if efiRemovable is selected
Date: Mon, 20 Oct 2025 21:30:07 +0000
Message-ID: <453874.c3423795988@nixpkgs.nixlore.dev>
In-Reply-To: <453874@nixpkgs.nixlore.dev>
References: <453874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453874#issuecomment-3423795988
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't seem to work.

It installs all the files to `/EFI/BOOT` but the config still has `/efi/refind`
```
timeout 5
default_selection 2

# NixOS boot entries start here
menuentry "NixOS default profile Generation 197" {
  loader /efi/refind/kernels/c55z5v2kq9a7vl0s7g4ngk224p5xph3d-linux-x86_64-unknown-linux-gnu-6.17.0-bzImage
  initrd /efi/refind/kernels/gl6sk96xhnpa3mzxci4x3ldq87idgidw-initrd-linux-x86_64-unknown-linux-gnu-6.17.0-initrd
  options "init=/nix/store/g3mzj9ixld5zncavxf1y8nvaq5z2770j-nixos-system-ms-7c94-25.11.19700101.dirty/init zswap.enabled=1 pcie_acs_override=downstream,multifunction amd_pstate=active mitigations=off panic=1 nowatchdog nmi_watchdog=0 quiet rd.systemd.show_status=auto rd.udev.log_priority=3 root=fstab loglevel=3 net.ifnames=0 lsm=landlock,yama,bpf"
}
menuentry "NixOS default profile Generation 196" {
  loader /efi/refind/kernels/c55z5v2kq9a7vl0s7g4ngk224p5xph3d-linux-x86_64-unknown-linux-gnu-6.17.0-bzImage
  initrd /efi/refind/kernels/gl6sk96xhnpa3mzxci4x3ldq87idgidw-initrd-linux-x86_64-unknown-linux-gnu-6.17.0-initrd
  options "init=/nix/store/lhfnbwiz1vh0r071f0w3agx3g78x11wd-nixos-system-ms-7c94-25.11.19700101.dirty/init zswap.enabled=1 pcie_acs_override=downstream,multifunction amd_pstate=active mitigations=off panic=1 nowatchdog nmi_watchdog=0 quiet rd.systemd.show_status=auto rd.udev.log_priority=3 root=fstab loglevel=3 net.ifnames=0 lsm=landlock,yama,bpf"
}

# NixOS boot entries end here
```
