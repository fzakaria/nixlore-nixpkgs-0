From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aircrack-ng: Unable to put more than one interface into monitor mode
Date: Tue, 29 Jul 2025 18:24:56 +0000
Message-ID: <429427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429427
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I was testing out aircrack-ng package preparing to demonstrate Evil-Twin Attacks to my college.

I booted my system set one interface to monitor mode and then i can't do it anymore to any other interface other than the one i first set to monitor mode

I rebooted and could set interface 2 to monitor mode but now interface 1 from the first trial no longer works

### Steps to reproduce

set an interface to monitor mode using `sudo aircrack-ng start <interface>`
and then try to set another which you won't be able to do

### Expected behaviour

setting both interfaces into monitor mode

### Screenshots

_No response_

### Relevant log output
```console
>>>>>>Hi Masrkai! ~/Programs/airgeddon
21:14:40[masrkai_NixOS]$ sudo systemctl stop NetworkManager
[sudo] password for masrkai: 
>>>>>>Hi Masrkai! ~/Programs/airgeddon
21:14:51[masrkai_NixOS]$ iw dev
phy#1
        Interface wlan1
                ifindex 4
                wdev 0x100000001
                addr d0:37:45:82:f5:fa
                type monitor
                channel 1 (2412 MHz), width: 20 MHz (no HT), center1: 2412 MHz
                txpower 20.00 dBm
                multicast TXQ:
                        qsz-byt qsz-pkt flows   drops   marks   overlmt hashcol tx-bytes        tx-packets
                        0       0       0       0       0       0       0       0               0
phy#0
        Interface wlan0
                ifindex 3
                wdev 0x1
                addr 3c:0a:f3:12:e3:41
                type managed
                txpower 20.00 dBm
                multicast TXQ:
                        qsz-byt qsz-pkt flows   drops   marks   overlmt hashcol tx-bytes        tx-packets
                        0       0       0       0       0       0       0       0               0
>>>>>>Hi Masrkai! ~/Programs/airgeddon
21:16:04[masrkai_NixOS]$ sudo airmon-ng start wlan0

Found 1 processes that could cause trouble.
Kill them using 'airmon-ng check kill' before putting
the card in monitor mode, they will interfere by changing channels
and sometimes putting the interface back in managed mode

    PID Name
   1478 wpa_supplicant

PHY     Interface       Driver          Chipset

null
                ??????          non-mac80211 device? (report this!)
null    wlan0
                ??????          non-mac80211 device? (report this!)
phy1    wlan1           rtl8xxxu        TP-Link TL-WN722N v2/v3 [Realtek RTL8188EUS]

>>>>>>Hi Masrkai! ~/Programs/airgeddon
21:16:16[masrkai_NixOS]$ sudo airmon-ng check kill

Killing these processes:

    PID Name
   1478 wpa_supplicant

>>>>>>Hi Masrkai! ~/Programs/airgeddon
21:16:25[masrkai_NixOS]$ sudo airmon-ng start wlan0


PHY     Interface       Driver          Chipset

null
                ??????          non-mac80211 device? (report this!)
null    wlan0
                ??????          non-mac80211 device? (report this!)
phy1    wlan1           rtl8xxxu        TP-Link TL-WN722N v2/v3 [Realtek RTL8188EUS]
```
### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7, NixOS, 25.05 (Warbler), 25.05.806796.92c2e04a4755`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/1hb3jxk3xxvhmc2mgx3jjglnijxzradn-nixos-25.05/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429427
