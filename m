From: "JustinLex" <JustinLex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.mullvad-vpn: Fails to open userspace tunnel when in-tunnel IPv6 is enabled
Date: Thu, 28 May 2026 08:02:58 +0000
Message-ID: <525136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525136
X-GitHub-Login: JustinLex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When in-tunnel IPv6 is enabled, the Mullvad VPN daemon uses iproute2 to configure the IPv6 address on the tunnel interface. The systemd service in NixOS, mullvad-daemon.service, does not have iproute2 on its path and fails to open the tunnel when in-tunnel IPv6 is enabled. If you run the same command as the systemd service with sudo in the user environment, the tunnel starts normally.

### Steps to reproduce

Enable `services.mullvad-vpn`. Under "VPN Settings", enable "In-tunnel IPv6". Try to start the VPN, the tunnel will fail to start.

### Expected behaviour

The Mullvad systemd service should have iproute2 on the path and should be able to open the tunnel with IPv6.

### Screenshots

https://github.com/user-attachments/assets/125c0d0c-606f-4d4d-9ccc-43be0c9357b9

### Relevant log output
```console
The systemd service logs this to the journal when it fails to open the tunnelw ith IPv6 enabled:

maj 28 09:57:05 dio mullvad-daemon[1579273]: DEBUG mullvad_daemon: Settings: , wg mtu: unset, wg ip version: any, multihop: on, ipv6 (tun): on, lan: on, pq: on, obfs: auto, dns: default
maj 28 09:57:05 dio mullvad-daemon[1579273]:  WARN netlink_packet_route::link::buffer_tool: Specified IFLA_INET6_CONF NLA attribute holds more(most likely new kernel) data which is unknown to netlink-packet-route crate, expecting 236, got 240
maj 28 09:57:05 dio mullvad-daemon[1579273]:  WARN netlink_packet_route::link::buffer_tool: Specified IFLA_INET6_CONF NLA attribute holds more(most likely new kernel) data which is unknown to netlink-packet-route crate, expecting 236, got 240
maj 28 09:57:05 dio mullvad-daemon[1579273]:  WARN netlink_packet_route::link::buffer_tool: Specified IFLA_INET6_CONF NLA attribute holds more(most likely new kernel) data which is unknown to netlink-packet-route crate, expecting 236, got 240
maj 28 09:57:05 dio mullvad-daemon[1579273]:  WARN netlink_packet_route::link::buffer_tool: Specified IFLA_INET6_CONF NLA attribute holds more(most likely new kernel) data which is unknown to netlink-packet-route crate, expecting 236, got 240
maj 28 09:57:05 dio mullvad-daemon[1579273]:  WARN netlink_packet_route::link::buffer_tool: Specified IFLA_INET6_CONF NLA attribute holds more(most likely new kernel) data which is unknown to netlink-packet-route crate, expecting 236, got 240
maj 28 09:57:05 dio mullvad-daemon[1579273]:  WARN netlink_packet_route::link::buffer_tool: Specified IFLA_INET6_CONF NLA attribute holds more(most likely new kernel) data which is unknown to netlink-packet-route crate, expecting 236, got 240
maj 28 09:57:05 dio mullvad-daemon[1579273]:  WARN netlink_packet_route::link::buffer_tool: Specified IFLA_INET6_CONF NLA attribute holds more(most likely new kernel) data which is unknown to netlink-packet-route crate, expecting 236, got 240
maj 28 09:57:05 dio mullvad-daemon[1579273]:  WARN netlink_packet_route::link::buffer_tool: Specified IFLA_INET6_CONF NLA attribute holds more(most likely new kernel) data which is unknown to netlink-packet-route crate, expecting 236, got 240
maj 28 09:57:05 dio mullvad-daemon[1579273]:  INFO talpid_routing::imp::imp: Found MTU: 1400 on device wlan0 which is different from the standard 1500
maj 28 09:57:05 dio mullvad-daemon[1579273]: DEBUG talpid_wireguard: Tunnel MTU: 1280
maj 28 09:57:05 dio mullvad-daemon[1579273]: DEBUG talpid_wireguard: Using userspace WireGuard implementation
maj 28 09:57:05 dio mullvad-daemon[1579273]:  WARN netlink_packet_route::link::buffer_tool: Specified IFLA_INET6_CONF NLA attribute holds more(most likely new kernel) data which is unknown to netlink-packet-route crate, expecting 236, got 240
maj 28 09:57:05 dio mullvad-daemon[1579273]: DEBUG talpid_core::tunnel_state_machine::connecting_state: The tunnel disconnected unexpectedly
maj 28 09:57:05 dio mullvad-daemon[1579273]: ERROR talpid_core::tunnel_state_machine::connecting_state: Error: Failed to start tunnel
maj 28 09:57:05 dio mullvad-daemon[1579273]: Caused by: Failed while listening for events from the Wireguard tunnel
maj 28 09:57:05 dio mullvad-daemon[1579273]: Caused by: Tunnel failed
maj 28 09:57:05 dio mullvad-daemon[1579273]: Caused by: Failed to setup a tunnel device
maj 28 09:57:05 dio mullvad-daemon[1579273]: Caused by: Failed to set IPv6 address
maj 28 09:57:05 dio mullvad-daemon[1579273]: Caused by: No such file or directory (os error 2)
maj 28 09:57:05 dio mullvad-daemon[1579273]: DEBUG talpid_routing::imp::imp: Clearing routes
maj 28 09:57:05 dio mullvad-daemon[1579273]:  INFO talpid_core::firewall: Applying firewall policy: Blocked. Allowing LAN. Allowing endpoint: 45.83.223.196:443/TCP
maj 28 09:57:05 dio mullvad-daemon[1579273]: DEBUG mullvad_daemon: New tunnel state: Disconnecting(Reconnect)
maj 28 09:57:05 dio mullvad-daemon[1579273]: DEBUG mullvad_daemon: New tunnel state: Error(ErrorState { cause: StartTunnelError, block_failure: None })
maj 28 09:57:05 dio mullvad-daemon[1579273]:  INFO mullvad_daemon: Blocking all network connections, reason: Failed to start connection to remote server
maj 28 09:57:15 dio mullvad-daemon[1579273]: DEBUG mullvad_daemon::management_interface: get_version_info


I used this command to run the mullvad daemon with strace using the systemd service environment:


LOCALE_ARCHIVE=/nix/store/aqxbzfr0gjmp8jxfllva6acabppvgvgv-glibc-locales-2.42-61/lib/locale/locale-archive PATH=/nix/store/bs3myr97dqvz8y1vlvwkv97ib5kdrl9n-openresolv-3.17.0/bin:/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin:/nix/store/vhsirn9m1ifmnw5g1qczzhvqkx6lw1if-findutils-4.10.0/bin:/nix/store/wf7lr2hf43546jc5kwqh3dbxnpcnw1mn-gnugrep-3.12/bin:/nix/store/af4a8i43kc2ss4rnmf0swkk2mprsw6xq-gnused-4.9/bin:/nix/store/9rpism89x6lyjcwzzkp6kana25rs03nn-systemd-260.1/bin:/nix/store/bs3myr97dqvz8y1vlvwkv97ib5kdrl9n-openresolv-3.17.0/sbin:/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/sbin:/nix/store/vhsirn9m1ifmnw5g1qczzhvqkx6lw1if-findutils-4.10.0/sbin:/nix/store/wf7lr2hf43546jc5kwqh3dbxnpcnw1mn-gnugrep-3.12/sbin:/nix/store/af4a8i43kc2ss4rnmf0swkk2mprsw6xq-gnused-4.9/sbin:/nix/store/9rpism89x6lyjcwzzkp6kana25rs03nn-systemd-260.1/sbin:/nix/store/r1mzfs885is8zv9z769wf216dyi313cn-strace-7.0/bin strace -f /nix/store/phqdjcsbd7shbygzfzvp14g5kx6gym16-mullvad-vpn-2026.1/bin/mullvad-daemon -v --disable-stdout-timestamps


Output from running the systemd service environment with strace:


[pid 1576895] execve("/nix/store/bs3myr97dqvz8y1vlvwkv97ib5kdrl9n-openresolv-3.17.0/bin/ip", ["ip", "-6", "addr", "add", "fc00:bbbb:bbbb:bb01:d:0:d:77d1", "dev", "wg0-mullvad"], 0x7fff36baf958 /* 126 vars */) = -1 ENOENT (No such file or directory)
[pid 1576895] execve("/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/bin/ip", ["ip", "-6", "addr", "add", "fc00:bbbb:bbbb:bb01:d:0:d:77d1", "dev", "wg0-mullvad"], 0x7fff36baf958 /* 126 vars */) = -1 ENOENT (No such file or directory)
[pid 1576895] execve("/nix/store/vhsirn9m1ifmnw5g1qczzhvqkx6lw1if-findutils-4.10.0/bin/ip", ["ip", "-6", "addr", "add", "fc00:bbbb:bbbb:bb01:d:0:d:77d1", "dev", "wg0-mullvad"], 0x7fff36baf958 /* 126 vars */) = -1 ENOENT (No such file or directory)
[pid 1576895] execve("/nix/store/wf7lr2hf43546jc5kwqh3dbxnpcnw1mn-gnugrep-3.12/bin/ip", ["ip", "-6", "addr", "add", "fc00:bbbb:bbbb:bb01:d:0:d:77d1", "dev", "wg0-mullvad"], 0x7fff36baf958 /* 126 vars */) = -1 ENOENT (No such file or directory)
[pid 1576895] execve("/nix/store/af4a8i43kc2ss4rnmf0swkk2mprsw6xq-gnused-4.9/bin/ip", ["ip", "-6", "addr", "add", "fc00:bbbb:bbbb:bb01:d:0:d:77d1", "dev", "wg0-mullvad"], 0x7fff36baf958 /* 126 vars */) = -1 ENOENT (No such file or directory)
[pid 1576895] execve("/nix/store/9rpism89x6lyjcwzzkp6kana25rs03nn-systemd-260.1/bin/ip", ["ip", "-6", "addr", "add", "fc00:bbbb:bbbb:bb01:d:0:d:77d1", "dev", "wg0-mullvad"], 0x7fff36baf958 /* 126 vars */) = -1 ENOENT (No such file or directory)
[pid 1576895] execve("/nix/store/bs3myr97dqvz8y1vlvwkv97ib5kdrl9n-openresolv-3.17.0/sbin/ip", ["ip", "-6", "addr", "add", "fc00:bbbb:bbbb:bb01:d:0:d:77d1", "dev", "wg0-mullvad"], 0x7fff36baf958 /* 126 vars */) = -1 ENOENT (No such file or directory)
[pid 1576895] execve("/nix/store/jjxngswsb214vb58qx485jhmilf0kxxy-coreutils-9.10/sbin/ip", ["ip", "-6", "addr", "add", "fc00:bbbb:bbbb:bb01:d:0:d:77d1", "dev", "wg0-mullvad"], 0x7fff36baf958 /* 126 vars */) = -1 ENOENT (No such file or directory)
[pid 1576895] execve("/nix/store/vhsirn9m1ifmnw5g1qczzhvqkx6lw1if-findutils-4.10.0/sbin/ip", ["ip", "-6", "addr", "add", "fc00:bbbb:bbbb:bb01:d:0:d:77d1", "dev", "wg0-mullvad"], 0x7fff36baf958 /* 126 vars */) = -1 ENOENT (No such file or directory)
[pid 1576895] execve("/nix/store/wf7lr2hf43546jc5kwqh3dbxnpcnw1mn-gnugrep-3.12/sbin/ip", ["ip", "-6", "addr", "add", "fc00:bbbb:bbbb:bb01:d:0:d:77d1", "dev", "wg0-mullvad"], 0x7fff36baf958 /* 126 vars */) = -1 ENOENT (No such file or directory)
[pid 1576895] execve("/nix/store/af4a8i43kc2ss4rnmf0swkk2mprsw6xq-gnused-4.9/sbin/ip", ["ip", "-6", "addr", "add", "fc00:bbbb:bbbb:bb01:d:0:d:77d1", "dev", "wg0-mullvad"], 0x7fff36baf958 /* 126 vars */) = -1 ENOENT (No such file or directory)
[pid 1576895] execve("/nix/store/9rpism89x6lyjcwzzkp6kana25rs03nn-systemd-260.1/sbin/ip", ["ip", "-6", "addr", "add", "fc00:bbbb:bbbb:bb01:d:0:d:77d1", "dev", "wg0-mullvad"], 0x7fff36baf958 /* 126 vars */) = -1 ENOENT (No such file or directory)
[pid 1576895] execve("/nix/store/r1mzfs885is8zv9z769wf216dyi313cn-strace-7.0/bin/ip", ["ip", "-6", "addr", "add", "fc00:bbbb:bbbb:bb01:d:0:d:77d1", "dev", "wg0-mullvad"], 0x7fff36baf958 /* 126 vars */) = -1 ENOENT (No such file or directory)
[pid 1576895] exit_group(127)           = ?
[pid 1576857] <... clone3 resumed>)     = 1576895
[pid 1576895] +++ exited with 127 +++
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.5, NixOS, 26.05 (Yarara), 26.05.20260510.da5ad66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/ldwapm29wjwan94c9nqjv57jssqrs0rh-nixpkgs/nixpkgs`
```
### Notify maintainers

@cole-h

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525136
