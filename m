From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-firmware regression: MediaTek mt7921e WiFi broken
Date: Sat, 20 Sep 2025 05:46:49 +0000
Message-ID: <444538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444538
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After updating `linux-firmware` in nixpkgs, my MediaTek mt7921e no longer initializes correctly. Which cause the wifi interface (wlp1s0) loss.

With `linux-firmware-20250917`, the interface never comes up.  
With `linux-firmware-20250808`, it works fine.

### Steps to reproduce

1. Use a system with MediaTek MT7921e (PCIe) WiFi card.
2. Boot NixOS with `linux-firmware-20250917`.
3. Observe dmesg: the driver `mt7921e` loads but fails to fully initialize, and no WiFi interface is created.
4. Downgrade `linux-firmware` to `20250808`.
5. Reboot and observe dmesg: firmware loads successfully and WiFi interface (wlp1s0) is created and works.

### Expected behaviour

WiFi driver `mt7921e` loads firmware successfully and wifi interface is created.

### Screenshots

_No response_

### Relevant log output

```console
**using 20250917 (broken)**:

❯ sudo dmesg | rg mt7921e 
[ 7.680113] mt7921e 0000:01:00.0: ASIC revision: 79220010 
[ 7.760309] mt7921e 0000:01:00.0: HW/SW Version: 0x8a108a10, Build Time: 20250903123148a 
[ 7.775795] mt7921e 0000:01:00.0: WM Firmware Version: ____000000, Build Time: 20250903123243

**using 20250808 (working)**:

❯ sudo dmesg | rg mt7921e
[    6.280151] mt7921e 0000:01:00.0: ASIC revision: 79220010
[    6.363186] mt7921e 0000:01:00.0: HW/SW Version: 0x8a108a10, Build Time: 20250523103150a
[    6.377903] mt7921e 0000:01:00.0: WM Firmware Version: ____000000, Build Time: 20250523103234
[    7.508428] mt7921e 0000:01:00.0 wlp1s0: renamed from wlan0
```

### Additional context

### Related link
Related issue: https://gitlab.archlinux.org/archlinux/packaging/packages/linux-firmware/-/issues/29
Possible related upstream commit: https://gitlab.com/kernel-firmware/linux-firmware/-/commit/4573c02ca0caf001c5ce5dbb62015d588258588b

### System metadata

```
❯ lspci | grep -i wireless
01:00.0 Network controller: MEDIATEK Corp. MT7922 802.11ax PCI Express Wireless Network Adapter
```

### Notify maintainers

@K900 (who update the linux-firmware 20250917) @fpletz 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/444538
