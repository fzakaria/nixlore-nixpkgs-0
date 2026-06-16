From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus-aircrack: switch to gglluukk's fork
Date: Tue, 16 Jun 2026 09:32:14 +0000
Message-ID: <521901.r4505020995@nixpkgs.nixlore.dev>
In-Reply-To: <521901@nixpkgs.nixlore.dev>
References: <521901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521901#pullrequestreview-4505020995
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It works on my x86_64-linux NixOS desktop with an ASUS USB-AC58 USB Wireless adapter. You saved my day!

I integrated it with my local packages with the `callPackage <package>.override { }` trick.
```nix
{ config, lib, pkgs, ... }:
{
  boot.extraModulePackages = with config.boot.kernelPackages; [
    # RealTek RTL8188eus WiFi driver, for ASUS USB-BT500 WiFi adapter
    rtl8188eus-aircrack

    # RealTek RT[LW]8[78]xx WiFi drivers
    rtw88
  ];

  boot.kernelPackages =
    pkgs.linuxPackages.extend (
      final: previous:
      {
        rtl8188eus-aircrack =
          final.callPackage
            config._module.args.nixpkgs-rtl8188eus-aircrack.legacyPackages.${
              _module.args.system
            }.linuxPackages.rtl8188eus-aircrack.override
            { };
      }
    );
}
```
`[root@nixos-202404:~]# nix-info -m` output:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
