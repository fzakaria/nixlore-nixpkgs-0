From: "dubyatp" <dubyatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager: 10-second delay for wifi after wake
Date: Sun, 04 Jan 2026 17:17:09 +0000
Message-ID: <476906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476906
X-GitHub-Login: dubyatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Recently updated to the latest unstable and started noticing a 10-15 second delay for the wifi to connect after waking my laptop from sleep. Normally it would instantly connect. Not sure if this is specifically a NetworkManager issue or a problem with `wpa_supplicant` , or perhaps the wireless drivers but I doubt that.

Laptop:
Framework 13 (Ryzen 7040)

Wifi Card:
`01:00.0 Network controller: Intel Corporation Wi-Fi 6E(802.11ax) AX210/AX1675* 2x2 [Typhoon Peak] (rev 1a)`

### Steps to reproduce

Simply waking my laptop up from sleep mode, unlocking Hyprland and checking for an internet connection (as well as looking at the wireless icon in my hyprbar), bug is when there's a 10-15 second delta between waking and the wireless connection is started

### Expected behaviour

Wifi should instantly connect upon wake from sleep

### Screenshots

_No response_

### Relevant log output
```console
NetworkManager:
Jan 03 15:15:09 duby-framework NetworkManager[1197]: <warn>  [1767471309.2117] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '0': No such file or directory
Jan 03 15:18:34 duby-framework NetworkManager[1197]: <warn>  [1767471514.4005] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 15:18:34 duby-framework NetworkManager[1197]: <warn>  [1767471514.4322] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 15:18:34 duby-framework NetworkManager[1197]: <warn>  [1767471514.5934] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 15:18:34 duby-framework NetworkManager[1197]: <error> [1767471514.5949] device (wlp1s0): Couldn't initialize supplicant interface: Name owner lost
Jan 03 15:18:44 duby-framework NetworkManager[1197]: <warn>  [1767471524.8322] device (wlp1s0): re-acquiring supplicant interface (#1).
Jan 03 15:18:44 duby-framework NetworkManager[1197]: <warn>  [1767471524.8638] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 15:37:57 duby-framework NetworkManager[1197]: <warn>  [1767472677.8406] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 15:37:57 duby-framework NetworkManager[1197]: <error> [1767472677.8409] device (wlp1s0): Couldn't initialize supplicant interface: Name owner lost
Jan 03 15:38:07 duby-framework NetworkManager[1197]: <warn>  [1767472687.6954] device (wlp1s0): re-acquiring supplicant interface (#1).
Jan 03 15:38:07 duby-framework NetworkManager[1197]: <warn>  [1767472687.7277] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 16:35:41 duby-framework NetworkManager[1197]: <warn>  [1767476141.8887] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 16:35:41 duby-framework NetworkManager[1197]: <error> [1767476141.8892] device (wlp1s0): Couldn't initialize supplicant interface: Name owner lost
Jan 03 16:35:51 duby-framework NetworkManager[1197]: <warn>  [1767476151.8148] device (wlp1s0): re-acquiring supplicant interface (#1).
Jan 03 16:35:51 duby-framework NetworkManager[1197]: <warn>  [1767476151.8516] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 20:12:41 duby-framework NetworkManager[1197]: <warn>  [1767489161.8731] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 20:12:41 duby-framework NetworkManager[1197]: <error> [1767489161.8734] device (wlp1s0): Couldn't initialize supplicant interface: Name owner lost
Jan 03 20:12:52 duby-framework NetworkManager[1197]: <warn>  [1767489172.2166] device (wlp1s0): re-acquiring supplicant interface (#1).
Jan 03 20:12:52 duby-framework NetworkManager[1197]: <warn>  [1767489172.2452] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 21:26:41 duby-framework NetworkManager[1197]: <warn>  [1767493601.5193] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 21:26:41 duby-framework NetworkManager[1197]: <warn>  [1767493601.5389] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 21:26:41 duby-framework NetworkManager[1197]: <warn>  [1767493601.6916] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 21:26:41 duby-framework NetworkManager[1197]: <error> [1767493601.6926] device (wlp1s0): Couldn't initialize supplicant interface: Name owner lost
Jan 03 21:26:52 duby-framework NetworkManager[1197]: <warn>  [1767493612.3253] device (wlp1s0): re-acquiring supplicant interface (#1).
Jan 03 21:26:52 duby-framework NetworkManager[1197]: <warn>  [1767493612.3630] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 21:33:54 duby-framework NetworkManager[1197]: <warn>  [1767494034.2219] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 03 21:33:54 duby-framework NetworkManager[1197]: <error> [1767494034.2221] device (wlp1s0): Couldn't initialize supplicant interface: Name owner lost
Jan 03 21:34:04 duby-framework NetworkManager[1197]: <warn>  [1767494044.5757] device (wlp1s0): re-acquiring supplicant interface (#1).
Jan 03 21:34:04 duby-framework NetworkManager[1197]: <warn>  [1767494044.6106] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 04 01:17:47 duby-framework NetworkManager[1197]: <warn>  [1767507467.3789] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 04 01:17:47 duby-framework NetworkManager[1197]: <error> [1767507467.3792] device (wlp1s0): Couldn't initialize supplicant interface: Name owner lost
Jan 04 01:17:57 duby-framework NetworkManager[1197]: <warn>  [1767507477.8339] device (wlp1s0): re-acquiring supplicant interface (#1).
Jan 04 01:17:57 duby-framework NetworkManager[1197]: <warn>  [1767507477.8655] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 04 07:21:43 duby-framework NetworkManager[1197]: <warn>  [1767529303.3790] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 04 07:21:43 duby-framework NetworkManager[1197]: <error> [1767529303.3793] device (wlp1s0): Couldn't initialize supplicant interface: Name owner lost
Jan 04 07:21:53 duby-framework NetworkManager[1197]: <warn>  [1767529313.3987] device (wlp1s0): re-acquiring supplicant interface (#1).
Jan 04 07:21:53 duby-framework NetworkManager[1197]: <warn>  [1767529313.4300] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 04 08:02:35 duby-framework NetworkManager[1197]: <warn>  [1767531755.6280] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 04 08:02:35 duby-framework NetworkManager[1197]: <error> [1767531755.6282] device (wlp1s0): Couldn't initialize supplicant interface: Name owner lost
Jan 04 08:02:46 duby-framework NetworkManager[1197]: <warn>  [1767531766.1168] device (wlp1s0): re-acquiring supplicant interface (#1).
Jan 04 08:02:46 duby-framework NetworkManager[1197]: <warn>  [1767531766.1417] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 04 10:55:02 duby-framework NetworkManager[1197]: <warn>  [1767542102.3945] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 04 10:55:02 duby-framework NetworkManager[1197]: <error> [1767542102.3948] device (wlp1s0): Couldn't initialize supplicant interface: Name owner lost
Jan 04 10:55:13 duby-framework NetworkManager[1197]: <warn>  [1767542113.0636] device (wlp1s0): re-acquiring supplicant interface (#1).
Jan 04 10:55:13 duby-framework NetworkManager[1197]: <warn>  [1767542113.0943] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 04 11:54:07 duby-framework NetworkManager[1197]: <warn>  [1767545647.3819] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable
Jan 04 11:54:07 duby-framework NetworkManager[1197]: <error> [1767545647.3822] device (wlp1s0): Couldn't initialize supplicant interface: Name owner lost
Jan 04 11:54:17 duby-framework NetworkManager[1197]: <warn>  [1767545657.1676] device (wlp1s0): re-acquiring supplicant interface (#1).
Jan 04 11:54:17 duby-framework NetworkManager[1197]: <warn>  [1767545657.1994] device (p2p-dev-wlp1s0): error setting IPv4 forwarding to '1': Resource temporarily unavailable

wpa_supplicant:
Jan 04 10:55:02 duby-framework wpa_supplicant[110168]: Successfully initialized wpa_supplicant
Jan 04 10:55:16 duby-framework wpa_supplicant[110168]: wlp1s0: CTRL-EVENT-REGDOM-CHANGE init=DRIVER type=COUNTRY alpha2=US
Jan 04 10:55:16 duby-framework wpa_supplicant[110168]: p2p-dev-wlp1s0: Channel list changed: 6 GHz was enabled
Jan 04 10:55:16 duby-framework wpa_supplicant[110168]: wlp1s0: Channel list changed: 6 GHz was enabled
Jan 04 10:55:16 duby-framework wpa_supplicant[110168]: wlp1s0: CTRL-EVENT-REGDOM-CHANGE init=DRIVER type=COUNTRY alpha2=US
Jan 04 10:55:16 duby-framework wpa_supplicant[110168]: wlp1s0: SME: Trying to authenticate with ac:8b:a9:db:07:a6 (SSID='wirelessnetwork1' freq=5745 MHz)
Jan 04 10:55:16 duby-framework wpa_supplicant[110168]: wlp1s0: Trying to associate with ac:8b:a9:db:07:a6 (SSID='wirelessnetwork1' freq=5745 MHz)
Jan 04 10:55:16 duby-framework wpa_supplicant[110168]: wlp1s0: Associated with ac:8b:a9:db:07:a6
Jan 04 10:55:16 duby-framework wpa_supplicant[110168]: wlp1s0: CTRL-EVENT-SUBNET-STATUS-UPDATE status=0
Jan 04 10:55:16 duby-framework wpa_supplicant[110168]: wlp1s0: WPA: Key negotiation completed with ac:8b:a9:db:07:a6 [PTK=CCMP GTK=CCMP]
Jan 04 10:55:16 duby-framework wpa_supplicant[110168]: wlp1s0: CTRL-EVENT-CONNECTED - Connection to ac:8b:a9:db:07:a6 completed [id=0 id_str=]
Jan 04 10:55:16 duby-framework wpa_supplicant[110168]: wlp1s0: RRM: Unexpected neighbor report
Jan 04 11:22:36 duby-framework wpa_supplicant[110168]: nl80211: send_event_marker failed: Source based routing not supported
Jan 04 11:22:36 duby-framework wpa_supplicant[110168]: wlp1s0: CTRL-EVENT-DISCONNECTED bssid=ac:8b:a9:db:07:a6 reason=3 locally_generated=1
Jan 04 11:22:36 duby-framework wpa_supplicant[110168]: wlp1s0: CTRL-EVENT-DSCP-POLICY clear_all
Jan 04 11:22:37 duby-framework wpa_supplicant[110168]: p2p-dev-wlp1s0: CTRL-EVENT-DSCP-POLICY clear_all
Jan 04 11:22:37 duby-framework wpa_supplicant[110168]: p2p-dev-wlp1s0: CTRL-EVENT-DSCP-POLICY clear_all
Jan 04 11:22:37 duby-framework wpa_supplicant[110168]: nl80211: deinit ifname=p2p-dev-wlp1s0 disabled_11b_rates=0
Jan 04 11:22:37 duby-framework wpa_supplicant[110168]: wlp1s0: CTRL-EVENT-DSCP-POLICY clear_all
Jan 04 11:22:37 duby-framework wpa_supplicant[110168]: wlp1s0: CTRL-EVENT-DSCP-POLICY clear_all
Jan 04 11:22:37 duby-framework wpa_supplicant[110168]: nl80211: deinit ifname=wlp1s0 disabled_11b_rates=0
Jan 04 11:54:07 duby-framework systemd[1]: Stopping WPA Supplicant instance...
░░ Subject: A stop job for unit wpa_supplicant.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A stop job for unit wpa_supplicant.service has begun execution.
░░ 
░░ The job identifier is 14820.
Jan 04 11:54:07 duby-framework systemd[1]: wpa_supplicant.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit wpa_supplicant.service has successfully entered the 'dead' state.
Jan 04 11:54:07 duby-framework systemd[1]: Stopped WPA Supplicant instance.
░░ Subject: A stop job for unit wpa_supplicant.service has finished
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A stop job for unit wpa_supplicant.service has finished.
░░ 
░░ The job identifier is 14820 and the job result is done.
Jan 04 11:54:07 duby-framework systemd[1]: wpa_supplicant.service: Consumed 177ms CPU time, 3.8M memory peak, 2.2M read from disk.
░░ Subject: Resources consumed by unit runtime
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit wpa_supplicant.service completed and consumed the indicated resources.
Jan 04 11:54:07 duby-framework systemd[1]: Starting WPA Supplicant instance...
░░ Subject: A start job for unit wpa_supplicant.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit wpa_supplicant.service has begun execution.
░░ 
░░ The job identifier is 14820.
Jan 04 11:54:07 duby-framework systemd[1]: Started WPA Supplicant instance.
░░ Subject: A start job for unit wpa_supplicant.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit wpa_supplicant.service has finished successfully.
░░ 
░░ The job identifier is 14820.
Jan 04 11:54:07 duby-framework wpa_supplicant[113748]: Successfully initialized wpa_supplicant
Jan 04 11:54:20 duby-framework wpa_supplicant[113748]: wlp1s0: CTRL-EVENT-REGDOM-CHANGE init=DRIVER type=COUNTRY alpha2=US
Jan 04 11:54:20 duby-framework wpa_supplicant[113748]: p2p-dev-wlp1s0: Channel list changed: 6 GHz was enabled
Jan 04 11:54:20 duby-framework wpa_supplicant[113748]: wlp1s0: Channel list changed: 6 GHz was enabled
Jan 04 11:54:20 duby-framework wpa_supplicant[113748]: wlp1s0: CTRL-EVENT-REGDOM-CHANGE init=DRIVER type=COUNTRY alpha2=US
Jan 04 11:54:20 duby-framework wpa_supplicant[113748]: wlp1s0: SME: Trying to authenticate with ac:8b:a9:db:07:a6 (SSID='wirelessnetwork1' freq=5745 MHz)
Jan 04 11:54:20 duby-framework wpa_supplicant[113748]: wlp1s0: Trying to associate with ac:8b:a9:db:07:a6 (SSID='wirelessnetwork1' freq=5745 MHz)
Jan 04 11:54:20 duby-framework wpa_supplicant[113748]: wlp1s0: Associated with ac:8b:a9:db:07:a6
Jan 04 11:54:20 duby-framework wpa_supplicant[113748]: wlp1s0: CTRL-EVENT-SUBNET-STATUS-UPDATE status=0
Jan 04 11:54:21 duby-framework wpa_supplicant[113748]: wlp1s0: WPA: Key negotiation completed with ac:8b:a9:db:07:a6 [PTK=CCMP GTK=CCMP]
Jan 04 11:54:21 duby-framework wpa_supplicant[113748]: wlp1s0: CTRL-EVENT-CONNECTED - Connection to ac:8b:a9:db:07:a6 completed [id=0 id_str=]
Jan 04 11:54:21 duby-framework wpa_supplicant[113748]: wlp1s0: RRM: Unexpected neighbor report
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`
```
### Notify maintainers

@obadz @jtojnar @MarcWeber @Ma27
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476906
