From: "shyuen" <shyuen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: Crashes and No preview
Date: Mon, 08 Jun 2026 16:30:46 +0000
Message-ID: <513195.c4651139965@nixpkgs.nixlore.dev>
In-Reply-To: <513195@nixpkgs.nixlore.dev>
References: <513195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4651139965
X-GitHub-Login: shyuen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on NixOS-unstable (NixOS 26.11) and recently encountered a similar issue running orca-slicer 2.3.2 on a machine with a AMD GPU after a system rebuild today (2026-06-08). Previous week's system rebuild on unstable was fine.

The preview doesn't show up, but the left panel is still visible.
https://github.com/user-attachments/assets/d00b0178-235a-470e-918a-58f1a756b46b

When I run `orca-slicer` from the terminal, the only thing I see is `No such file or directory` immediately after start up with no other errors.
```bash
$ orca-slicer
No such file or directory
```
If I swap between the tabs on top or perform some actions, it's possible to cause a segmentation fault.
```bash
$ orca-slicer
No such file or directory
Segmentation fault         (core dumped) orca-slicer
```
Here's my system info:
```bash
nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.11 (Zokor), 26.11.20260606.a799d3e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(shyuen): `"nixos"`
 - channels(root): `"home-manager, nixos-24.05, nixpkgs"`
 - nixpkgs: `/nix/store/wz6pw7bm0qmj0j6n8i2craddlhj662l5-source`
```
```
Operating System: NixOS 26.11
KDE Plasma Version: 6.6.5
KDE Frameworks Version: 6.26.0
Qt Version: 6.11.0
Kernel Version: 6.18.34 (64-bit)
Graphics Platform: Wayland
Processors: 16 × AMD Ryzen 7 9800X3D 8-Core Processor
Memory: 32 GiB of RAM (30.4 GiB usable)
Graphics Processor 1: AMD Radeon RX 6800 XT
Graphics Processor 2: AMD Ryzen 7 9800X3D 8-Core Processor
Manufacturer: Micro-Star International Co., Ltd.
Product Name: MS-7E49
System Version: 1.0
```
