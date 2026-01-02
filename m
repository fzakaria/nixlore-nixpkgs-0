From: "eldondev" <eldondev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking: TOCTOU bug in wpa_supplicant script
Date: Fri, 02 Jan 2026 04:18:45 +0000
Message-ID: <476115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476115
X-GitHub-Login: eldondev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When detecting the network interface name to pass to wpa_supplicant, it is possible for the shell script to choose the `wlan0` interface name before udev has a chance to rename the interface to its predictable interface name. In my case, this resulted in a service exit for wpa_supplicant. 

### Steps to reproduce

The timing on this is likely tricky to reproduce, because it would only occur when the udev rule is executed while wpa_supplicant is preparing to start.

### Expected behaviour

The wireless interface should come up and connect to the defined network.

### Screenshots

_No response_

### Relevant log output

```console
Jan 01 21:14:47 nixos systemd[1]: Starting Networking Setup...
Jan 01 21:14:47 nixos wpa_supplicant-start[583]: Adding interface wlan0
Jan 01 21:14:47 nixos kernel: input: HDA Intel PCH Mic as /devices/pci0000:00/0000:00:1b.0/sound/card0/input5
Jan 01 21:14:47 nixos kernel: intel_rapl_common: Found RAPL domain package
Jan 01 21:14:47 nixos kernel: intel_rapl_common: Found RAPL domain core
Jan 01 21:14:47 nixos kernel: input: HDA Intel PCH Line Out as /devices/pci0000:00/0000:00:1b.0/sound/card0/input6
Jan 01 21:14:47 nixos kernel: input: HDA Intel PCH HDMI/DP,pcm=3 as /devices/pci0000:00/0000:00:1b.0/sound/card0/input7
Jan 01 21:14:47 nixos kernel: input: HDA Intel PCH HDMI/DP,pcm=7 as /devices/pci0000:00/0000:00:1b.0/sound/card0/input8
Jan 01 21:14:47 nixos nsncd[655]: Jan 01 21:14:47.241 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
Jan 01 21:14:47 nixos systemd[1]: Started Name Service Cache Daemon (nsncd).
Jan 01 21:14:47 nixos systemd[1]: Reached target Host and Network Name Lookups.
Jan 01 21:14:47 nixos systemd[1]: Reached target User and Group Name Lookups.
Jan 01 21:14:47 nixos systemd[1]: linger-users.service: Deactivated successfully.
Jan 01 21:14:47 nixos systemd[1]: Finished linger-users.service.
Jan 01 21:14:47 nixos kernel: Creating 1 MTD partitions on "intel-spi":
Jan 01 21:14:47 nixos kernel: 0x000000000000-0x000000800000 : "BIOS"
Jan 01 21:14:47 nixos systemd[1]: Using hardware watchdog /dev/watchdog0: 'iTCO_wdt', version 3.
Jan 01 21:14:47 nixos systemd[1]: Watchdog running with a hardware timeout of 30s.
Jan 01 21:14:47 nixos wpa_supplicant[583]: Successfully initialized wpa_supplicant
Jan 01 21:14:47 nixos systemd-timesyncd[402]: Network configuration changed, trying to establish connection.
Jan 01 21:14:47 nixos systemd-timesyncd[402]: Network configuration changed, trying to establish connection.
Jan 01 21:14:47 nixos systemd[1]: Started Load/Save RF Kill Switch Status.
Jan 01 21:14:47 nixos systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
Jan 01 21:14:47 nixos systemd[1]: Stopped Virtual Console Setup.
Jan 01 21:14:47 nixos systemd[1]: Stopping Virtual Console Setup...
Jan 01 21:14:47 nixos systemd[1]: Starting Virtual Console Setup...
Jan 01 21:14:47 nixos kernel: iwlwifi 0000:03:00.0: Registered PHC clock: iwlwifi-PTP, with index: 0
Jan 01 21:14:47 nixos kernel: iwlwifi 0000:03:00.0 wlp3s0: renamed from wlan0 (while UP)
Jan 01 21:14:47 nixos kernel: NET: Registered PF_PACKET protocol family
Jan 01 21:14:47 nixos systemd[1]: Finished Networking Setup.
Jan 01 21:14:47 nixos systemd[1]: Reached target Network.
Jan 01 21:14:47 nixos wpa_supplicant[583]: l2_packet_init: ioctl[SIOCGIFINDEX]: No such device
Jan 01 21:14:47 nixos systemd[1]: Starting SSH Daemon...
Jan 01 21:14:47 nixos systemd[1]: Starting Permit User Sessions...
Jan 01 21:14:47 nixos systemd[1]: Started xinetd server.
Jan 01 21:14:47 nixos wpa_supplicant[583]: wlan0: CTRL-EVENT-DSCP-POLICY clear_all
Jan 01 21:14:47 nixos wpa_supplicant[583]: wlan0: CTRL-EVENT-DSCP-POLICY clear_all
Jan 01 21:14:47 nixos wpa_supplicant[583]: nl80211: deinit ifname=wlan0 disabled_11b_rates=0
Jan 01 21:14:47 nixos wpa_supplicant[583]: Could not read interface wlan0 flags: No such device
Jan 01 21:14:47 nixos systemd[1]: wpa_supplicant.service: Main process exited, code=exited, status=255/EXCEPTION
Jan 01 21:14:47 nixos systemd[1]: :5:185m:5:185mwpa_supplicant.service: Failed with result 'exit-code'.
Jan 01 21:14:47 nixos systemd[1]: wpa_supplicant.service: Consumed 323ms CPU time, 11.8M memory peak, 9.8M read from disk.
```

### Additional context

This seems likely tricky to address, given networking hardware may take arbitrary amounts of time to start up. I am new to nixos, and so may have missed something obvious, but I didn't see a way to set a restart policy on the systemd unit, which seems like it would trivially resolve this (and I think might also generally be a good idea).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05pre917670.c0b0e0fddf73`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/yqafm53xxr97mxfgvw04bbk86ak24ag5-nixos/nixos`

### Notify maintainers


@rnhmjoj 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/476115
