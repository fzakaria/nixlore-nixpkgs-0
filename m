From: "Electrenator" <Electrenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/create_ap: Failes to renew IPv4 adress via DHCP of AP in bridge mode
Date: Thu, 06 Nov 2025 13:57:11 +0000
Message-ID: <457043.c3497389035@nixpkgs.nixlore.dev>
In-Reply-To: <457043@nixpkgs.nixlore.dev>
References: <457043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457043#issuecomment-3497389035
X-GitHub-Login: Electrenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this is also an issue using create_ap on a non-nixos host which uses network manager so it is likely an upstream issue. Not sure how the described issue impacts IPv6 renewals but I'm not willing to let a "broken" system run for 7 to 30 days to see how this impacts IPv6 address renewals.

Funnily it does seem to work with `networking.networkmanager.enable = false` seemingly running with `dhcpcd` which keeps the DHCP lease on `enu1u1u1` and giving `wlan0` an adress set to a ip of `169.254.145.12/16`.

"ip a" with AP enabled on "networking.networkmanager.enable = false" + related logs
```console
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000  
   link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00  
   inet 127.0.0.1/8 scope host lo  
      valid_lft forever preferred_lft forever  
   inet6 ::1/128 scope host noprefixroute    
      valid_lft forever preferred_lft forever  
2: wlan0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel master br0 state UP group default q  
len 1000  
   link/ether [mac] brd ff:ff:ff:ff:ff:ff  
   inet 169.254.145.12/16 brd 169.254.255.255 scope global noprefixroute wlan0  
      valid_lft forever preferred_lft forever  
   inet6 fe80::[mac with ff:fe]/64 scope link    
      valid_lft forever preferred_lft forever  
3: enu1u1u1: <BROADCAST,MULTICAST,PROMISC,UP,LOWER_UP> mtu 1500 qdisc fq_codel master br0 state UP grou  
p default qlen 1000  
   link/ether [mac1] brd ff:ff:ff:ff:ff:ff  
   inet 10.66.6.13/24 brd 10.66.6.255 scope global dynamic noprefixroute enu1u1u1  
      valid_lft 44sec preferred_lft 36sec  
   inet6 fe80::[mac 1with ff:fe]/64 scope link    
      valid_lft forever preferred_lft forever  
4: br0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000  
   link/ether [mac2] brd ff:ff:ff:ff:ff:ff  
   inet6 2001:db8::[slaac part]/64 scope global dynamic mngtmpaddr proto kernel_ra    
      valid_lft 2591986sec preferred_lft 604786sec  
   inet6 fe80::[mac2 with ff:fe]/64 scope link proto kernel_ll    
      valid_lft forever preferred_lft forever
```
Related logs
```console
Nov 05 20:25:25 testing-pi nixos[2315]: switching to system configuration /nix/store/bb8b0a4708aikn3pmqrj3ks88spbq7xn-nixos-system-testing-pi-25.05.811770.78e34d1667d3
Nov 05 20:25:25 testing-pi wpa_supplicant[869]: p2p-dev-wlan0: CTRL-EVENT-DSCP-POLICY clear_all
Nov 05 20:25:25 testing-pi systemd[1]: Stopping Network Manager...
Nov 05 20:25:25 testing-pi systemd[1]: Stopping WPA supplicant...
Nov 05 20:25:26 testing-pi wpa_supplicant[869]: p2p-dev-wlan0: CTRL-EVENT-DSCP-POLICY clear_all
Nov 05 20:25:26 testing-pi wpa_supplicant[869]: nl80211: deinit ifname=p2p-dev-wlan0 disabled_11b_rates=0
Nov 05 20:25:26 testing-pi wpa_supplicant[869]: p2p-dev-wlan0: CTRL-EVENT-TERMINATING
Nov 05 20:25:26 testing-pi wpa_supplicant[869]: wlan0: CTRL-EVENT-DSCP-POLICY clear_all
Nov 05 20:25:26 testing-pi wpa_supplicant[869]: wlan0: CTRL-EVENT-DSCP-POLICY clear_all
Nov 05 20:25:26 testing-pi wpa_supplicant[869]: nl80211: deinit ifname=wlan0 disabled_11b_rates=0
Nov 05 20:25:26 testing-pi wpa_supplicant[869]: wlan0: CTRL-EVENT-TERMINATING
Nov 05 20:25:26 testing-pi systemd[1]: wpa_supplicant.service: Deactivated successfully.
Nov 05 20:25:26 testing-pi systemd[1]: Stopped WPA supplicant.
Nov 05 20:25:26 testing-pi systemd[1]: wpa_supplicant.service: Consumed 810ms CPU time, 6.9M memory peak, 1.3M memory swap peak, 9.7M read from disk, 1.3M written to disk.
Nov 05 20:25:26 testing-pi systemd[1]: NetworkManager.service: Deactivated successfully.
Nov 05 20:25:26 testing-pi systemd[1]: Stopped Network Manager.
Nov 05 20:25:26 testing-pi systemd[1]: NetworkManager.service: Consumed 3.090s CPU time, 18.7M memory peak, 664K memory swap peak, 17.5M read from disk, 724K written to disk, 5.4K incoming IP traffic, 3.4K outgoing IP traffic.
Nov 05 20:25:35 testing-pi systemd[1]: Starting DHCP Client...
Nov 05 20:25:36 testing-pi dhcpcd[2429]: dhcpcd-10.1.0 starting
Nov 05 20:25:36 testing-pi dhcpcd[2467]: dev: loaded udev
Nov 05 20:25:36 testing-pi dhcpcd[2467]: DUID 00:01:00:01:2e:f7:4d:ff:[enu1u1u1 mac]
Nov 05 20:25:36 testing-pi systemd[1]: Started Create AP Service.
Nov 05 20:25:36 testing-pi dhcpcd[2467]: wlan0: waiting for carrier
Nov 05 20:25:36 testing-pi dhcpcd[2467]: enu1u1u1: IAID eb:45:ba:11
Nov 05 20:25:36 testing-pi dhcpcd[2467]: enu1u1u1: soliciting an IPv6 router
Nov 05 20:25:36 testing-pi dhcpcd[2467]: enu1u1u1: Router Advertisement from fe80::[enu1u1u1 mac]
Nov 05 20:25:36 testing-pi dhcpcd[2467]: enu1u1u1: adding address 2001:db8::[local part]/64
Nov 05 20:25:36 testing-pi dhcpcd[2467]: enu1u1u1: adding route to 2001:db8::/64
Nov 05 20:25:36 testing-pi dhcpcd[2467]: enu1u1u1: adding default route via fe80::[enu1u1u1 mac]
Nov 05 20:25:36 testing-pi create_ap[2500]: WARN: brmfmac driver doesn't work properly with virtual interfaces and
Nov 05 20:25:36 testing-pi create_ap[2500]:       it can cause kernel panic. For this reason we disallow virtual
Nov 05 20:25:36 testing-pi create_ap[2500]:       interfaces for your adapter.
Nov 05 20:25:36 testing-pi create_ap[2500]:       For more info: https://github.com/oblique/create_ap/issues/203
Nov 05 20:25:37 testing-pi create_ap[2500]: WARN: Your adapter does not fully support AP virtual interface, enabling --no-virt
Nov 05 20:25:37 testing-pi create_ap[2500]: Config dir: /tmp/create_ap.wlan0.conf.A4hvDgGQ
Nov 05 20:25:37 testing-pi create_ap[2500]: PID: 2500
Nov 05 20:25:38 testing-pi dhcpcd[2467]: enu1u1u1: soliciting a DHCP lease
Nov 05 20:25:38 testing-pi dhcpcd[2467]: enu1u1u1: offered 10.66.6.13 from 10.66.6.1
Nov 05 20:25:38 testing-pi dhcpcd[2467]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:25:38 testing-pi dhcpcd[2467]: enu1u1u1: adding route to 10.66.6.0/24
Nov 05 20:25:38 testing-pi dhcpcd[2467]: enu1u1u1: adding default route via 10.66.6.1
Nov 05 20:25:38 testing-pi create_ap[2500]: Sharing Internet using method: bridge
Nov 05 20:25:38 testing-pi systemd[1]: Started DHCP Client.
Nov 05 20:25:38 testing-pi dhcpcd[2467]: enu1u1u1: pid 2673 deleted IP address 10.66.6.13/24
Nov 05 20:25:39 testing-pi create_ap[2500]: Create a bridge interface... br2 created.
Nov 05 20:25:39 testing-pi create_ap[2500]: hostapd command-line interface: hostapd_cli -p /tmp/create_ap.wlan0.conf.A4hvDgGQ/hostapd_ctrl
Nov 05 20:25:39 testing-pi create_ap[2688]: WARN: Low entropy detected. We recommend you to install `haveged'
Nov 05 20:25:39 testing-pi create_ap[2695]: wlan0: interface state UNINITIALIZED->ENABLED
Nov 05 20:25:39 testing-pi create_ap[2695]: wlan0: AP-ENABLED
Nov 05 20:25:39 testing-pi systemd-coredump[2694]: Process 2467 (dhcpcd) of user 999 dumped core.
                                                   
                                                   Stack trace of thread 2467:
                                                   #0  0x000000000042a640 n/a (n/a + 0x0)
                                                   #1  0x000000000042acf4 n/a (n/a + 0x0)
                                                   #2  0x000000000042acf4 n/a (n/a + 0x0)
                                                   #3  0x0000000000425fd8 n/a (n/a + 0x0)
                                                   #4  0x0000000000429994 n/a (n/a + 0x0)
                                                   #5  0x000000000042afc0 n/a (n/a + 0x0)
                                                   #6  0x0000000000421814 n/a (n/a + 0x0)
                                                   #7  0x000000000041ff8c n/a (n/a + 0x0)
                                                   #8  0x0000000000420238 n/a (n/a + 0x0)
                                                   #9  0x000000000040df08 n/a (n/a + 0x0)
                                                   #10 0x000000000040fb44 n/a (n/a + 0x0)
                                                   #11 0x000000000040888c n/a (n/a + 0x0)
                                                   #12 0x0000ffff9aa262b4 n/a (n/a + 0x0)
                                                   #13 0x0000ffff9aa26398 n/a (n/a + 0x0)
                                                   #14 0x0000000000409830 n/a (n/a + 0x0)
                                                   ELF object binary architecture: AARCH64
Nov 05 20:25:41 testing-pi dhcpcd[2727]: dhcpcd-10.1.0 starting
Nov 05 20:25:41 testing-pi dhcpcd[2736]: dev: loaded udev
Nov 05 20:25:40 testing-pi systemd[1]: dhcpcd.service: Main process exited, code=dumped, status=11/SEGV
Nov 05 20:25:41 testing-pi dhcpcd[2736]: DUID 00:01:00:01:2e:f7:4d:ff:[enu1u1u1 mac]
Nov 05 20:25:40 testing-pi systemd[1]: dhcpcd.service: Failed with result 'core-dump'.
Nov 05 20:25:41 testing-pi dhcpcd[2736]: wlan0: connected to Access Point:
Nov 05 20:25:40 testing-pi systemd[1]: dhcpcd.service: Consumed 1.379s CPU time, 6M memory peak, 1.3M read from disk, 4K written to disk, 1.7K incoming IP traffic, 56B outgoing IP traffic.
Nov 05 20:25:41 testing-pi dhcpcd[2736]: wlan0: IAID eb:10:ef:44
Nov 05 20:25:40 testing-pi systemd[1]: dhcpcd.service: Scheduled restart job, restart counter is at 1.
Nov 05 20:25:41 testing-pi dhcpcd[2736]: wlan0: adding address fe80::[wlan0 mac ff:fe]
Nov 05 20:25:40 testing-pi systemd[1]: Starting DHCP Client...
Nov 05 20:25:41 testing-pi dhcpcd[2736]: enu1u1u1: IAID eb:45:ba:11
Nov 05 20:25:41 testing-pi dhcpcd[2736]: enu1u1u1: adding address fe80::[enu1u1u1 mac ff:fe]
Nov 05 20:25:41 testing-pi dhcpcd[2736]: wlan0: soliciting a DHCP lease
Nov 05 20:25:42 testing-pi dhcpcd[2736]: enu1u1u1: rebinding lease of 10.66.6.13
Nov 05 20:25:42 testing-pi dhcpcd[2736]: enu1u1u1: probing address 10.66.6.13/24
Nov 05 20:25:42 testing-pi dhcpcd[2736]: wlan0: soliciting an IPv6 router
Nov 05 20:25:43 testing-pi dhcpcd[2736]: enu1u1u1: soliciting an IPv6 router
Nov 05 20:25:44 testing-pi dhcpcd[2736]: enu1u1u1: [enu1u1u1 generated mac]([enu1u1u1 generated mac]) claims 10.66.6.13
Nov 05 20:25:44 testing-pi dhcpcd[2736]: enu1u1u1: DAD detected 10.66.6.13
Nov 05 20:25:44 testing-pi dhcpcd[2736]: enu1u1u1: DAD detected 10.66.6.13
Nov 05 20:25:45 testing-pi dhcpcd[2736]: enu1u1u1: soliciting a DHCP lease
Nov 05 20:25:45 testing-pi dhcpcd[2736]: enu1u1u1: offered 10.66.6.13 from 10.66.6.1
Nov 05 20:25:45 testing-pi dhcpcd[2736]: enu1u1u1: ignoring offer of 10.66.6.13 from 10.66.6.1
Nov 05 20:25:45 testing-pi dhcpcd[2736]: enu1u1u1: probing address 10.66.6.13/24
Nov 05 20:25:46 testing-pi dhcpcd[2736]: wlan0: probing for an IPv4LL address
Nov 05 20:25:50 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:25:50 testing-pi dhcpcd[2736]: enu1u1u1: adding route to 10.66.6.0/24
Nov 05 20:25:50 testing-pi dhcpcd[2736]: if_route (ADD): File exists
Nov 05 20:25:50 testing-pi dhcpcd[2736]: if_route (ADD): Network is unreachable
Nov 05 20:25:50 testing-pi dhcpcd[2736]: if_route (ADD): File exists
Nov 05 20:25:50 testing-pi dhcpcd[2736]: enu1u1u1: adding default route via 10.66.6.1
Nov 05 20:25:50 testing-pi dhcpcd[2736]: if_route (ADD): Network is unreachable
Nov 05 20:25:51 testing-pi systemd[1]: Started DHCP Client.
Nov 05 20:25:51 testing-pi dhcpcd[2736]: wlan0: using IPv4LL address 169.254.145.12
Nov 05 20:25:51 testing-pi dhcpcd[2736]: wlan0: adding route to 169.254.0.0/16
Nov 05 20:25:51 testing-pi dhcpcd[2736]: enu1u1u1: adding route to 10.66.6.0/24
Nov 05 20:25:51 testing-pi dhcpcd[2736]: if_route (ADD): File exists
Nov 05 20:25:51 testing-pi dhcpcd[2736]: enu1u1u1: adding default route via 10.66.6.1
Nov 05 20:25:51 testing-pi dhcpcd[2736]: if_route (ADD): Network is unreachable
Nov 05 20:25:51 testing-pi nixos[2315]: finished switching to system configuration /nix/store/bb8b0a4708aikn3pmqrj3ks88spbq7xn-nixos-system-testing-pi-25.05.811770.78e34d1667d3
Nov 05 20:25:51 testing-pi systemd[1]: nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Nov 05 20:25:51 testing-pi systemd[1]: nixos-rebuild-switch-to-configuration.service: Consumed 2.470s CPU time, 21.5M memory peak, 13.1M read from disk, 44K written to disk.
Nov 05 20:25:54 testing-pi dhcpcd[2736]: wlan0: no IPv6 Routers available
Nov 05 20:25:55 testing-pi dhcpcd[2736]: enu1u1u1: no IPv6 Routers available
Nov 05 20:26:20 testing-pi dhcpcd[2736]: enu1u1u1: adding route to 10.66.6.0/24
Nov 05 20:26:20 testing-pi dhcpcd[2736]: if_route (ADD): File exists
Nov 05 20:26:20 testing-pi dhcpcd[2736]: enu1u1u1: adding default route via 10.66.6.1
Nov 05 20:26:20 testing-pi dhcpcd[2736]: if_route (ADD): Network is unreachable
Nov 05 20:26:26 testing-pi dhcpcd[2736]: enu1u1u1: [enu1u1u1 generated mac]([enu1u1u1 generated mac]) claims 10.66.6.13
Nov 05 20:26:50 testing-pi dhcpcd[2736]: enu1u1u1: dhcp_sendudp: Network is unreachable
Nov 05 20:26:50 testing-pi dhcpcd[2736]: enu1u1u1: adding route to 10.66.6.0/24
Nov 05 20:26:50 testing-pi dhcpcd[2736]: enu1u1u1: adding default route via 10.66.6.1
Nov 05 20:27:42 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:27:42 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:28:21 testing-pi create_ap[2695]: wlan0: STA [wlan0 generated mac] IEEE 802.11: associated
Nov 05 20:28:21 testing-pi hostapd[2695]: wlan0: STA [wlan0 generated mac] IEEE 802.11: associated
Nov 05 20:28:21 testing-pi create_ap[2695]: wlan0: AP-STA-CONNECTED [wlan0 generated mac]
Nov 05 20:28:21 testing-pi create_ap[2695]: wlan0: STA [wlan0 generated mac] RADIUS: starting accounting session 5680D6F2ECE549F2
Nov 05 20:28:21 testing-pi create_ap[2695]: wlan0: STA [wlan0 generated mac] WPA: pairwise key handshake completed (RSN)
Nov 05 20:28:21 testing-pi create_ap[2695]: wlan0: EAPOL-4WAY-HS-COMPLETED [wlan0 generated mac]
Nov 05 20:28:21 testing-pi hostapd[2695]: wlan0: STA [wlan0 generated mac] RADIUS: starting accounting session 5680D6F2ECE549F2
Nov 05 20:28:21 testing-pi hostapd[2695]: wlan0: STA [wlan0 generated mac] WPA: pairwise key handshake completed (RSN)
Nov 05 20:28:34 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:28:34 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:29:26 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:29:26 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:30:18 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:30:18 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:31:11 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:31:11 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:32:03 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:32:03 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:32:55 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:32:55 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:33:47 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:33:47 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:34:39 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:34:39 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:35:31 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:35:31 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:36:23 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:36:23 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:37:15 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:37:15 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:38:07 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:38:07 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:38:59 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:38:59 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
Nov 05 20:39:51 testing-pi dhcpcd[2736]: enu1u1u1: failed to renew DHCP, rebinding
Nov 05 20:39:51 testing-pi dhcpcd[2736]: enu1u1u1: leased 10.66.6.13 for 60 seconds
```
"ip a" with AP enabled on "networking.networkmanager.enable = true"
```console
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host noprefixroute 
       valid_lft forever preferred_lft forever
2: wlan0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel master br1 state UP group default qlen 1000
    link/ether [mac] brd ff:ff:ff:ff:ff:ff
    inet6 fe80::[mac with ff:fe]/64 scope link proto kernel_ll 
       valid_lft forever preferred_lft forever
3: enu1u1u1: <BROADCAST,MULTICAST,PROMISC,UP,LOWER_UP> mtu 1500 qdisc fq_codel master br1 state UP group default qlen 1000
    link/ether [mac2] brd ff:ff:ff:ff:ff:ff
    inet6 fe80::[mac2 with ff:fe]/64 scope link proto kernel_ll 
       valid_lft forever preferred_lft forever
4: br1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether [mac3] brd ff:ff:ff:ff:ff:ff
    inet6 2001:db8::[slaac part]/64 scope global dynamic mngtmpaddr proto kernel_ra 
       valid_lft 2591991sec preferred_lft 604791sec
    inet6 fe80::[mac3 with ff:fe]/64 scope link proto kernel_ll 
       valid_lft forever preferred_lft forever
```
