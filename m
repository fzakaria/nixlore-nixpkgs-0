From: "Electrenator" <Electrenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/create_ap: Failes to renew IPv4 adress via DHCP of AP in bridge mode
Date: Thu, 30 Oct 2025 17:06:25 +0000
Message-ID: <457043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457043
X-GitHub-Login: Electrenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

It appears that create_ap has issues regarding the renewal of the *host*'s IPv4 address when in "bridge" mode. This is not an issue when operating with the standard "NAT" mode. Not sure if this is a mismatch with how Nix manages networking or a thing caused by the way create_ap does its things but it is not the behavior I would expect. 

This might an upstream issue but thought I would let it be known here first, especially given I won't be able to test this on a non-nix host for some time

### Steps to reproduce

- Have a Nix host setup with its Ethernet port ("enu1u1u1" used here) connected to a DHCPv4 managed network which also has an unused wlan interface ("wlan0" used here).
- Configure it with the following config;
```nix
{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
  ];

  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;

  networking.hostName = "testing-pi";
  networking.networkmanager.enable = true;
  networking.useDHCP = lib.mkDefault true; # Defined in in hardware-configuration.nix in my case but likely relevant here
  networking.tempAddresses = "disabled";
  time.timeZone = "Europe/Amsterdam";

  services.create_ap = {
    enable = true;
    settings = {
      INTERNET_IFACE = "enu1u1u1";
      PASSPHRASE = "LovelyTestingPassword20!";
      SSID = "testing-network";
      WIFI_IFACE = "wlan0";
      SHARE_METHOD = "bridge";
    };
  };

  users.users.username = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
      git
      screen
    ];
  };

  environment.systemPackages = with pkgs; [
    vim
    libraspberrypi
  ];
  environment.variables = {
    EDITOR = "vim";
  };

  # List services that you want to enable:
  # Needed for sure
  services.openssh.enable = true;

  networking.firewall.allowedTCPPorts = [ ];
  networking.firewall.allowedUDPPorts = [ ];

  system.copySystemConfiguration = true;
  system.stateVersion = "25.05";
}
```
- Build & switch the system.
- *Enjoy your AP while you wait for the DHCP lease to expire*.
- Observer that no new lease has been allocated.
- Retry with the `services.create_ap.settings.SHARE_METHOD` config line removed.
- Observer expected DHCP renewal behavior around the lease expire time.

### Expected behaviour

The renewal of the DHCPv4 lease when it expires like it does in the default `services.create_ap.settings.SHARE_METHOD` configuration as "NAT"

### Screenshots

_No response_

### Relevant log output

Bridged SHARE_METHOD:
```console
Oct 30 12:10:27 testing-pi systemd[1]: Started Create AP Service.
Oct 30 12:10:28 testing-pi create_ap[269742]: WARN: brmfmac driver doesn't work properly with virtual interfaces and
Oct 30 12:10:28 testing-pi create_ap[269742]:       it can cause kernel panic. For this reason we disallow virtual
Oct 30 12:10:28 testing-pi create_ap[269742]:       interfaces for your adapter.
Oct 30 12:10:28 testing-pi create_ap[269742]:       For more info: https://github.com/oblique/create_ap/issues/203
Oct 30 12:10:28 testing-pi create_ap[269742]: WARN: Your adapter does not fully support AP virtual interface, enabling --no-virt
Oct 30 12:10:28 testing-pi create_ap[269742]: Config dir: /tmp/create_ap.wlan0.conf.frXqlH3P
Oct 30 12:10:28 testing-pi create_ap[269742]: PID: 269742
Oct 30 12:10:29 testing-pi nixos[269204]: finished switching to system configuration /nix/store/ymbzp4axpw73i1wvcnw6lv2zhnc8rq4r-nixos-system-testing-pi-25.05.811770.78e34d1667d3
Oct 30 12:10:30 testing-pi systemd[1]: nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Oct 30 12:10:30 testing-pi systemd[1]: nixos-rebuild-switch-to-configuration.service: Consumed 7.589s CPU time, 26.1M memory peak, 17.3M read from disk, 52K written to disk.
Oct 30 12:10:31 testing-pi wpa_supplicant[907]: p2p-dev-wlan0: CTRL-EVENT-DSCP-POLICY clear_all
Oct 30 12:10:31 testing-pi wpa_supplicant[907]: p2p-dev-wlan0: CTRL-EVENT-DSCP-POLICY clear_all
Oct 30 12:10:31 testing-pi wpa_supplicant[907]: nl80211: deinit ifname=p2p-dev-wlan0 disabled_11b_rates=0
Oct 30 12:10:31 testing-pi wpa_supplicant[907]: wlan0: CTRL-EVENT-DSCP-POLICY clear_all
Oct 30 12:10:31 testing-pi wpa_supplicant[907]: wlan0: CTRL-EVENT-DSCP-POLICY clear_all
Oct 30 12:10:31 testing-pi wpa_supplicant[907]: nl80211: deinit ifname=wlan0 disabled_11b_rates=0
Oct 30 12:10:33 testing-pi create_ap[269742]: Network Manager found, set wlan0 as unmanaged device... DONE
Oct 30 12:10:34 testing-pi create_ap[269742]: Sharing Internet using method: bridge
Oct 30 12:10:38 testing-pi create_ap[269742]: Create a bridge interface... br0 created.
Oct 30 12:10:38 testing-pi create_ap[269742]: hostapd command-line interface: hostapd_cli -p /tmp/create_ap.wlan0.conf.frXqlH3P/hostapd_ctrl
Oct 30 12:10:38 testing-pi create_ap[270195]: WARN: Low entropy detected. We recommend you to install `haveged'
Oct 30 12:10:39 testing-pi create_ap[270200]: wlan0: interface state UNINITIALIZED->ENABLED
Oct 30 12:10:39 testing-pi create_ap[270200]: wlan0: AP-ENABLED
```

Default SHARE_METHOD:
```console
Oct 30 11:42:48 testing-pi systemd[1]: Started Create AP Service.
Oct 30 11:42:49 testing-pi nixos[256441]: finished switching to system configuration /nix/store/426zpi2rd0ib37zsn1cl6pzgr1yqxhzh-nixos-system-testing-pi-25.05.811770.78e34d1667d3
Oct 30 11:42:49 testing-pi systemd[1]: nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Oct 30 11:42:49 testing-pi systemd[1]: nixos-rebuild-switch-to-configuration.service: Consumed 3.418s CPU time, 33M memory peak, 23.6M read from disk, 44K written to disk.
Oct 30 11:42:51 testing-pi create_ap[257006]: WARN: brmfmac driver doesn't work properly with virtual interfaces and
Oct 30 11:42:51 testing-pi create_ap[257006]:       it can cause kernel panic. For this reason we disallow virtual
Oct 30 11:42:51 testing-pi create_ap[257006]:       interfaces for your adapter.
Oct 30 11:42:51 testing-pi create_ap[257006]:       For more info: https://github.com/oblique/create_ap/issues/203
Oct 30 11:42:51 testing-pi create_ap[257006]: WARN: Your adapter does not fully support AP virtual interface, enabling --no-virt
Oct 30 11:42:51 testing-pi create_ap[257006]: Config dir: /tmp/create_ap.wlan0.conf.HqvwUZC7
Oct 30 11:42:51 testing-pi create_ap[257006]: PID: 257006
Oct 30 11:42:53 testing-pi wpa_supplicant[907]: p2p-dev-wlan0: CTRL-EVENT-DSCP-POLICY clear_all
Oct 30 11:42:53 testing-pi wpa_supplicant[907]: p2p-dev-wlan0: CTRL-EVENT-DSCP-POLICY clear_all
Oct 30 11:42:53 testing-pi wpa_supplicant[907]: nl80211: deinit ifname=p2p-dev-wlan0 disabled_11b_rates=0
Oct 30 11:42:53 testing-pi wpa_supplicant[907]: wlan0: CTRL-EVENT-DSCP-POLICY clear_all
Oct 30 11:42:53 testing-pi wpa_supplicant[907]: wlan0: CTRL-EVENT-DSCP-POLICY clear_all
Oct 30 11:42:53 testing-pi wpa_supplicant[907]: nl80211: deinit ifname=wlan0 disabled_11b_rates=0
Oct 30 11:42:56 testing-pi create_ap[257006]: Network Manager found, set wlan0 as unmanaged device... DONE
Oct 30 11:42:57 testing-pi create_ap[257006]: Sharing Internet using method: nat
Oct 30 11:42:57 testing-pi dnsmasq[257217]: started, version 2.91 cachesize 150
Oct 30 11:42:57 testing-pi dnsmasq[257217]: compile time options: IPv6 GNU-getopt DBus no-UBus no-i18n IDN DHCP DHCPv6 no-Lua TFTP conntrack ipset nftset auth DNSSEC loop-detect inotify dumpfile
Oct 30 11:42:57 testing-pi dnsmasq-dhcp[257217]: DHCP, IP range 192.168.12.1 -- 192.168.12.254, lease time 1d
Oct 30 11:42:57 testing-pi dnsmasq[257217]: reading /etc/resolv.conf
Oct 30 11:42:57 testing-pi dnsmasq[257217]: using nameserver 10.66.6.1#53
Oct 30 11:42:57 testing-pi dnsmasq[257217]: using nameserver 192.168.2.254#53
Oct 30 11:42:57 testing-pi dnsmasq[257217]: using nameserver fd::a:c0fe#53
Oct 30 11:42:57 testing-pi create_ap[257006]: hostapd command-line interface: hostapd_cli -p /tmp/create_ap.wlan0.conf.HqvwUZC7/hostapd_ctrl
Oct 30 11:42:57 testing-pi dnsmasq[257217]: cleared cache
Oct 30 11:42:57 testing-pi create_ap[257218]: WARN: Low entropy detected. We recommend you to install `haveged'
Oct 30 11:42:57 testing-pi create_ap[257223]: wlan0: interface state UNINITIALIZED->ENABLED
Oct 30 11:42:57 testing-pi create_ap[257223]: wlan0: AP-ENABLED
```

### Additional context

- Host: Raspberry Pi 3 Model B Plus Rev 1.3
- Host Swap size: 2048MiB 

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.05 (Warbler), 25.05.811770.78e34d1667d3`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/l4cpc32p0n7w47wl6djqqaph6c9b0g23-nixos-25.05/nixos`
 

### Notify maintainers

@onny 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457043
