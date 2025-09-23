From: "resursator" <resursator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amnezia-vpn-4.8.10.0: fails connection to AmneziaWG server
Date: Tue, 23 Sep 2025 07:48:03 +0000
Message-ID: <445442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445442
X-GitHub-Login: resursator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

AmneziaVPN client fails connection to server, it tries and fails immediately (``/nix/store/dz1jw4mkjm4m6w5bcp5gsc8cmr6v7ar8-amnezia-vpn-4.8.10.0``). I've tried an older version I had launched before just to be sure - it still works (``/nix/store/13d7biwnl59rhljnqmv14q8c0njlgipq-amnezia-vpn-4.8.9.2``).

### Steps to reproduce

1. Launch the service
```
sudo /nix/store/dz1jw4mkjm4m6w5bcp5gsc8cmr6v7ar8-amnezia-vpn-4.8.10.0/bin/AmneziaVPN-service
```
2. Press connect in AmneziaVPN client (previously configured AmneziaWG server)
3. It fails immediately


### Expected behaviour

AmneziaVPN connects to the server and vpn works as intended

### Screenshots

_No response_

### Relevant log output

```console
[resursator@homenix:~]$ sudo /nix/store/dz1jw4mkjm4m6w5bcp5gsc8cmr6v7ar8-amnezia-vpn-4.8.10.0/bin/AmneziaVPN-service 
[sudo] пароль для resursator: 
Started as system service
IpcProcessTun2Socks::IpcProcessTun2Socks()
[2025-09-23 07:13:47.008Z] [DEBUG] Amnezia Daemon : Daemon created
[2025-09-23 07:13:47.008Z] [DEBUG] Amnezia LinuxDaemon : Daemon created
[2025-09-23 07:13:47.008Z] [DEBUG] Amnezia WireguardUtilsLinux : WireguardUtilsLinux created.
[2025-09-23 07:13:47.008Z] [DEBUG] Amnezia DnsUtilsLinux : DnsUtilsLinux created.
[2025-09-23 07:13:47.014Z] [DEBUG] Amnezia IPUtilsLinux : IPUtilsLinux created.
[2025-09-23 07:13:47.017Z] [DEBUG] Amnezia DaemonLocalServer : /var/run/amneziavpn seems to be usable
[2025-09-23 07:13:47.017Z] [DEBUG] Amnezia DaemonLocalServer : Server path: /var/run/amneziavpn/daemon.socket
[2025-09-23 07:13:47.018Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -C OUTPUT -j amnvpn.anchors 2> /dev/null
[2025-09-23 07:13:47.019Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C OUTPUT -j amnvpn.anchors -t filter 2> /dev/null ; then iptables -D OUTPUT -j amnvpn.anchors -t filter; fi
[2025-09-23 07:13:47.019Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C OUTPUT -j amnvpn.anchors -t filter 2> /dev/null ; then ip6tables -D OUTPUT -j amnvpn.anchors -t filter; fi
[2025-09-23 07:13:47.020Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.anchors -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.anchors -t filter && iptables -X amnvpn.anchors -t filter; fi
[2025-09-23 07:13:47.021Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.anchors -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.anchors -t filter && ip6tables -X amnvpn.anchors -t filter; fi
[2025-09-23 07:13:47.021Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C PREROUTING -j amnvpn.anchors -t raw 2> /dev/null ; then iptables -D PREROUTING -j amnvpn.anchors -t raw; fi
[2025-09-23 07:13:47.022Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C PREROUTING -j amnvpn.anchors -t raw 2> /dev/null ; then ip6tables -D PREROUTING -j amnvpn.anchors -t raw; fi
[2025-09-23 07:13:47.023Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.anchors -n -t raw > /dev/null 2> /dev/null ; then iptables -F amnvpn.anchors -t raw && iptables -X amnvpn.anchors -t raw; fi
[2025-09-23 07:13:47.023Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.anchors -n -t raw > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.anchors -t raw && ip6tables -X amnvpn.anchors -t raw; fi
[2025-09-23 07:13:47.024Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C POSTROUTING -j amnvpn.anchors -t nat 2> /dev/null ; then iptables -D POSTROUTING -j amnvpn.anchors -t nat; fi
[2025-09-23 07:13:47.024Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C POSTROUTING -j amnvpn.anchors -t nat 2> /dev/null ; then ip6tables -D POSTROUTING -j amnvpn.anchors -t nat; fi
[2025-09-23 07:13:47.025Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.anchors -n -t nat > /dev/null 2> /dev/null ; then iptables -F amnvpn.anchors -t nat && iptables -X amnvpn.anchors -t nat; fi
[2025-09-23 07:13:47.026Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.anchors -n -t nat > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.anchors -t nat && ip6tables -X amnvpn.anchors -t nat; fi
[2025-09-23 07:13:47.026Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C OUTPUT -j amnvpn.anchors -t mangle 2> /dev/null ; then iptables -D OUTPUT -j amnvpn.anchors -t mangle; fi
[2025-09-23 07:13:47.027Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C OUTPUT -j amnvpn.anchors -t mangle 2> /dev/null ; then ip6tables -D OUTPUT -j amnvpn.anchors -t mangle; fi
[2025-09-23 07:13:47.027Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.anchors -n -t mangle > /dev/null 2> /dev/null ; then iptables -F amnvpn.anchors -t mangle && iptables -X amnvpn.anchors -t mangle; fi
[2025-09-23 07:13:47.028Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.anchors -n -t mangle > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.anchors -t mangle && ip6tables -X amnvpn.anchors -t mangle; fi
[2025-09-23 07:13:47.029Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C amnvpn.anchors -j amnvpn.a.000.allowLoopback -t filter 2> /dev/null ; then iptables -D amnvpn.anchors -j amnvpn.a.000.allowLoopback -t filter; fi
[2025-09-23 07:13:47.029Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.a.000.allowLoopback -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.a.000.allowLoopback -t filter && iptables -X amnvpn.a.000.allowLoopback -t filter; fi
[2025-09-23 07:13:47.030Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.000.allowLoopback -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.000.allowLoopback -t filter && iptables -X amnvpn.000.allowLoopback -t filter; fi
[2025-09-23 07:13:47.030Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C amnvpn.anchors -j amnvpn.a.000.allowLoopback -t filter 2> /dev/null ; then ip6tables -D amnvpn.anchors -j amnvpn.a.000.allowLoopback -t filter; fi
[2025-09-23 07:13:47.031Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.a.000.allowLoopback -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.a.000.allowLoopback -t filter && ip6tables -X amnvpn.a.000.allowLoopback -t filter; fi
[2025-09-23 07:13:47.032Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.000.allowLoopback -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.000.allowLoopback -t filter && ip6tables -X amnvpn.000.allowLoopback -t filter; fi
[2025-09-23 07:13:47.032Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C amnvpn.anchors -j amnvpn.a.400.allowPIA -t filter 2> /dev/null ; then iptables -D amnvpn.anchors -j amnvpn.a.400.allowPIA -t filter; fi
[2025-09-23 07:13:47.033Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.a.400.allowPIA -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.a.400.allowPIA -t filter && iptables -X amnvpn.a.400.allowPIA -t filter; fi
[2025-09-23 07:13:47.033Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.400.allowPIA -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.400.allowPIA -t filter && iptables -X amnvpn.400.allowPIA -t filter; fi
[2025-09-23 07:13:47.034Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C amnvpn.anchors -j amnvpn.a.400.allowPIA -t filter 2> /dev/null ; then ip6tables -D amnvpn.anchors -j amnvpn.a.400.allowPIA -t filter; fi
[2025-09-23 07:13:47.035Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.a.400.allowPIA -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.a.400.allowPIA -t filter && ip6tables -X amnvpn.a.400.allowPIA -t filter; fi
[2025-09-23 07:13:47.035Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.400.allowPIA -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.400.allowPIA -t filter && ip6tables -X amnvpn.400.allowPIA -t filter; fi
[2025-09-23 07:13:47.036Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C amnvpn.anchors -j amnvpn.a.320.allowDNS -t filter 2> /dev/null ; then iptables -D amnvpn.anchors -j amnvpn.a.320.allowDNS -t filter; fi
[2025-09-23 07:13:47.036Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.a.320.allowDNS -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.a.320.allowDNS -t filter && iptables -X amnvpn.a.320.allowDNS -t filter; fi
[2025-09-23 07:13:47.037Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.320.allowDNS -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.320.allowDNS -t filter && iptables -X amnvpn.320.allowDNS -t filter; fi
[2025-09-23 07:13:47.037Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C amnvpn.anchors -j amnvpn.a.310.blockDNS -t filter 2> /dev/null ; then iptables -D amnvpn.anchors -j amnvpn.a.310.blockDNS -t filter; fi
[2025-09-23 07:13:47.038Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.a.310.blockDNS -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.a.310.blockDNS -t filter && iptables -X amnvpn.a.310.blockDNS -t filter; fi
[2025-09-23 07:13:47.039Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.310.blockDNS -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.310.blockDNS -t filter && iptables -X amnvpn.310.blockDNS -t filter; fi
[2025-09-23 07:13:47.039Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C amnvpn.anchors -j amnvpn.a.310.blockDNS -t filter 2> /dev/null ; then ip6tables -D amnvpn.anchors -j amnvpn.a.310.blockDNS -t filter; fi
[2025-09-23 07:13:47.040Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.a.310.blockDNS -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.a.310.blockDNS -t filter && ip6tables -X amnvpn.a.310.blockDNS -t filter; fi
[2025-09-23 07:13:47.041Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.310.blockDNS -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.310.blockDNS -t filter && ip6tables -X amnvpn.310.blockDNS -t filter; fi
[2025-09-23 07:13:47.041Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C amnvpn.anchors -j amnvpn.a.300.allowLAN -t filter 2> /dev/null ; then iptables -D amnvpn.anchors -j amnvpn.a.300.allowLAN -t filter; fi
[2025-09-23 07:13:47.042Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.a.300.allowLAN -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.a.300.allowLAN -t filter && iptables -X amnvpn.a.300.allowLAN -t filter; fi
[2025-09-23 07:13:47.042Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.300.allowLAN -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.300.allowLAN -t filter && iptables -X amnvpn.300.allowLAN -t filter; fi
[2025-09-23 07:13:47.043Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C amnvpn.anchors -j amnvpn.a.300.allowLAN -t filter 2> /dev/null ; then ip6tables -D amnvpn.anchors -j amnvpn.a.300.allowLAN -t filter; fi
[2025-09-23 07:13:47.043Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.a.300.allowLAN -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.a.300.allowLAN -t filter && ip6tables -X amnvpn.a.300.allowLAN -t filter; fi
[2025-09-23 07:13:47.044Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.300.allowLAN -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.300.allowLAN -t filter && ip6tables -X amnvpn.300.allowLAN -t filter; fi
[2025-09-23 07:13:47.045Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C amnvpn.anchors -j amnvpn.a.290.allowDHCP -t filter 2> /dev/null ; then iptables -D amnvpn.anchors -j amnvpn.a.290.allowDHCP -t filter; fi
[2025-09-23 07:13:47.045Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.a.290.allowDHCP -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.a.290.allowDHCP -t filter && iptables -X amnvpn.a.290.allowDHCP -t filter; fi
[2025-09-23 07:13:47.046Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.290.allowDHCP -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.290.allowDHCP -t filter && iptables -X amnvpn.290.allowDHCP -t filter; fi
[2025-09-23 07:13:47.046Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C amnvpn.anchors -j amnvpn.a.290.allowDHCP -t filter 2> /dev/null ; then ip6tables -D amnvpn.anchors -j amnvpn.a.290.allowDHCP -t filter; fi
[2025-09-23 07:13:47.047Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.a.290.allowDHCP -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.a.290.allowDHCP -t filter && ip6tables -X amnvpn.a.290.allowDHCP -t filter; fi
[2025-09-23 07:13:47.048Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.290.allowDHCP -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.290.allowDHCP -t filter && ip6tables -X amnvpn.290.allowDHCP -t filter; fi
[2025-09-23 07:13:47.048Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C amnvpn.anchors -j amnvpn.a.250.blockIPv6 -t filter 2> /dev/null ; then ip6tables -D amnvpn.anchors -j amnvpn.a.250.blockIPv6 -t filter; fi
[2025-09-23 07:13:47.049Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.a.250.blockIPv6 -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.a.250.blockIPv6 -t filter && ip6tables -X amnvpn.a.250.blockIPv6 -t filter; fi
[2025-09-23 07:13:47.050Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.250.blockIPv6 -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.250.blockIPv6 -t filter && ip6tables -X amnvpn.250.blockIPv6 -t filter; fi
[2025-09-23 07:13:47.050Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C amnvpn.anchors -j amnvpn.a.200.allowVPN -t filter 2> /dev/null ; then iptables -D amnvpn.anchors -j amnvpn.a.200.allowVPN -t filter; fi
[2025-09-23 07:13:47.051Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.a.200.allowVPN -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.a.200.allowVPN -t filter && iptables -X amnvpn.a.200.allowVPN -t filter; fi
[2025-09-23 07:13:47.052Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.200.allowVPN -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.200.allowVPN -t filter && iptables -X amnvpn.200.allowVPN -t filter; fi
[2025-09-23 07:13:47.052Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C amnvpn.anchors -j amnvpn.a.200.allowVPN -t filter 2> /dev/null ; then ip6tables -D amnvpn.anchors -j amnvpn.a.200.allowVPN -t filter; fi
[2025-09-23 07:13:47.053Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.a.200.allowVPN -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.a.200.allowVPN -t filter && ip6tables -X amnvpn.a.200.allowVPN -t filter; fi
[2025-09-23 07:13:47.054Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.200.allowVPN -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.200.allowVPN -t filter && ip6tables -X amnvpn.200.allowVPN -t filter; fi
[2025-09-23 07:13:47.054Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C amnvpn.anchors -j amnvpn.a.120.blockNets -t filter 2> /dev/null ; then iptables -D amnvpn.anchors -j amnvpn.a.120.blockNets -t filter; fi
[2025-09-23 07:13:47.055Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.a.120.blockNets -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.a.120.blockNets -t filter && iptables -X amnvpn.a.120.blockNets -t filter; fi
[2025-09-23 07:13:47.056Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.120.blockNets -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.120.blockNets -t filter && iptables -X amnvpn.120.blockNets -t filter; fi
[2025-09-23 07:13:47.056Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C amnvpn.anchors -j amnvpn.a.110.allowNets -t filter 2> /dev/null ; then iptables -D amnvpn.anchors -j amnvpn.a.110.allowNets -t filter; fi
[2025-09-23 07:13:47.057Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.a.110.allowNets -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.a.110.allowNets -t filter && iptables -X amnvpn.a.110.allowNets -t filter; fi
[2025-09-23 07:13:47.058Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.110.allowNets -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.110.allowNets -t filter && iptables -X amnvpn.110.allowNets -t filter; fi
[2025-09-23 07:13:47.059Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C amnvpn.anchors -j amnvpn.a.100.blockAll -t filter 2> /dev/null ; then iptables -D amnvpn.anchors -j amnvpn.a.100.blockAll -t filter; fi
[2025-09-23 07:13:47.059Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.a.100.blockAll -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.a.100.blockAll -t filter && iptables -X amnvpn.a.100.blockAll -t filter; fi
[2025-09-23 07:13:47.060Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.100.blockAll -n -t filter > /dev/null 2> /dev/null ; then iptables -F amnvpn.100.blockAll -t filter && iptables -X amnvpn.100.blockAll -t filter; fi
[2025-09-23 07:13:47.061Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C amnvpn.anchors -j amnvpn.a.100.blockAll -t filter 2> /dev/null ; then ip6tables -D amnvpn.anchors -j amnvpn.a.100.blockAll -t filter; fi
[2025-09-23 07:13:47.061Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.a.100.blockAll -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.a.100.blockAll -t filter && ip6tables -X amnvpn.a.100.blockAll -t filter; fi
[2025-09-23 07:13:47.062Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.100.blockAll -n -t filter > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.100.blockAll -t filter && ip6tables -X amnvpn.100.blockAll -t filter; fi
[2025-09-23 07:13:47.062Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C amnvpn.anchors -j amnvpn.a.100.transIp -t nat 2> /dev/null ; then iptables -D amnvpn.anchors -j amnvpn.a.100.transIp -t nat; fi
[2025-09-23 07:13:47.063Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.a.100.transIp -n -t nat > /dev/null 2> /dev/null ; then iptables -F amnvpn.a.100.transIp -t nat && iptables -X amnvpn.a.100.transIp -t nat; fi
[2025-09-23 07:13:47.064Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.100.transIp -n -t nat > /dev/null 2> /dev/null ; then iptables -F amnvpn.100.transIp -t nat && iptables -X amnvpn.100.transIp -t nat; fi
[2025-09-23 07:13:47.064Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C amnvpn.anchors -j amnvpn.a.100.transIp -t nat 2> /dev/null ; then ip6tables -D amnvpn.anchors -j amnvpn.a.100.transIp -t nat; fi
[2025-09-23 07:13:47.065Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.a.100.transIp -n -t nat > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.a.100.transIp -t nat && ip6tables -X amnvpn.a.100.transIp -t nat; fi
[2025-09-23 07:13:47.066Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.100.transIp -n -t nat > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.100.transIp -t nat && ip6tables -X amnvpn.100.transIp -t nat; fi
[2025-09-23 07:13:47.066Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C amnvpn.anchors -j amnvpn.a.100.tagPkts -t mangle 2> /dev/null ; then iptables -D amnvpn.anchors -j amnvpn.a.100.tagPkts -t mangle; fi
[2025-09-23 07:13:47.067Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.a.100.tagPkts -n -t mangle > /dev/null 2> /dev/null ; then iptables -F amnvpn.a.100.tagPkts -t mangle && iptables -X amnvpn.a.100.tagPkts -t mangle; fi
[2025-09-23 07:13:47.068Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.100.tagPkts -n -t mangle > /dev/null 2> /dev/null ; then iptables -F amnvpn.100.tagPkts -t mangle && iptables -X amnvpn.100.tagPkts -t mangle; fi
[2025-09-23 07:13:47.068Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C amnvpn.anchors -j amnvpn.a.100.tagPkts -t mangle 2> /dev/null ; then ip6tables -D amnvpn.anchors -j amnvpn.a.100.tagPkts -t mangle; fi
[2025-09-23 07:13:47.069Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.a.100.tagPkts -n -t mangle > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.a.100.tagPkts -t mangle && ip6tables -X amnvpn.a.100.tagPkts -t mangle; fi
[2025-09-23 07:13:47.070Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.100.tagPkts -n -t mangle > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.100.tagPkts -t mangle && ip6tables -X amnvpn.100.tagPkts -t mangle; fi
[2025-09-23 07:13:47.070Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -C amnvpn.anchors -j amnvpn.a.100.vpnTunOnly -t raw 2> /dev/null ; then iptables -D amnvpn.anchors -j amnvpn.a.100.vpnTunOnly -t raw; fi
[2025-09-23 07:13:47.071Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.a.100.vpnTunOnly -n -t raw > /dev/null 2> /dev/null ; then iptables -F amnvpn.a.100.vpnTunOnly -t raw && iptables -X amnvpn.a.100.vpnTunOnly -t raw; fi
[2025-09-23 07:13:47.072Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if iptables -L amnvpn.100.vpnTunOnly -n -t raw > /dev/null 2> /dev/null ; then iptables -F amnvpn.100.vpnTunOnly -t raw && iptables -X amnvpn.100.vpnTunOnly -t raw; fi
[2025-09-23 07:13:47.072Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -C amnvpn.anchors -j amnvpn.a.100.vpnTunOnly -t raw 2> /dev/null ; then ip6tables -D amnvpn.anchors -j amnvpn.a.100.vpnTunOnly -t raw; fi
[2025-09-23 07:13:47.073Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.a.100.vpnTunOnly -n -t raw > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.a.100.vpnTunOnly -t raw && ip6tables -X amnvpn.a.100.vpnTunOnly -t raw; fi
[2025-09-23 07:13:47.073Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip6tables -L amnvpn.100.vpnTunOnly -n -t raw > /dev/null 2> /dev/null ; then ip6tables -F amnvpn.100.vpnTunOnly -t raw && ip6tables -X amnvpn.100.vpnTunOnly -t raw; fi
[2025-09-23 07:13:47.074Z] [INFO] Amnezia LinuxFirewall : Tearing down cgroup and routing rules
[2025-09-23 07:13:47.074Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ip rule list | grep -q 0x3211; then ip rule del from all fwmark 0x3211 lookup amnvpnrt 2> /dev/null ; fi
[2025-09-23 07:13:47.075Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip route flush table amnvpnrt
[2025-09-23 07:13:47.076Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip route flush cache
[2025-09-23 07:13:47.076Z] [DEBUG] Amnezia LinuxFirewall : LinuxFirewall::uninstall() complete
[2025-09-23 07:13:47.076Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.anchors -t filter || iptables -F amnvpn.anchors -t filter
[2025-09-23 07:13:47.077Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.anchors -t filter || ip6tables -F amnvpn.anchors -t filter
[2025-09-23 07:13:47.078Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.anchors -t raw || iptables -F amnvpn.anchors -t raw
[2025-09-23 07:13:47.078Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.anchors -t raw || ip6tables -F amnvpn.anchors -t raw
[2025-09-23 07:13:47.079Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.anchors -t nat || iptables -F amnvpn.anchors -t nat
[2025-09-23 07:13:47.080Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.anchors -t nat || ip6tables -F amnvpn.anchors -t nat
[2025-09-23 07:13:47.080Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.anchors -t mangle || iptables -F amnvpn.anchors -t mangle
[2025-09-23 07:13:47.081Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.anchors -t mangle || ip6tables -F amnvpn.anchors -t mangle
[2025-09-23 07:13:47.082Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.a.000.allowLoopback -t filter || iptables -F amnvpn.a.000.allowLoopback -t filter
[2025-09-23 07:13:47.082Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -C amnvpn.anchors -j amnvpn.a.000.allowLoopback -t filter 2> /dev/null ; then iptables -A amnvpn.anchors -j amnvpn.a.000.allowLoopback -t filter; fi
[2025-09-23 07:13:47.083Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.000.allowLoopback -t filter || iptables -F amnvpn.000.allowLoopback -t filter
[2025-09-23 07:13:47.084Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.000.allowLoopback -o lo+ -j ACCEPT -t filter
[2025-09-23 07:13:47.084Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.a.000.allowLoopback -t filter || ip6tables -F amnvpn.a.000.allowLoopback -t filter
[2025-09-23 07:13:47.085Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip6tables -C amnvpn.anchors -j amnvpn.a.000.allowLoopback -t filter 2> /dev/null ; then ip6tables -A amnvpn.anchors -j amnvpn.a.000.allowLoopback -t filter; fi
[2025-09-23 07:13:47.086Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.000.allowLoopback -t filter || ip6tables -F amnvpn.000.allowLoopback -t filter
[2025-09-23 07:13:47.086Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.000.allowLoopback -o lo+ -j ACCEPT -t filter
[2025-09-23 07:13:47.087Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.a.320.allowDNS -t filter || iptables -F amnvpn.a.320.allowDNS -t filter
[2025-09-23 07:13:47.088Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -C amnvpn.anchors -j amnvpn.a.320.allowDNS -t filter 2> /dev/null ; then iptables -A amnvpn.anchors -j amnvpn.a.320.allowDNS -t filter; fi
[2025-09-23 07:13:47.088Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.320.allowDNS -t filter || iptables -F amnvpn.320.allowDNS -t filter
[2025-09-23 07:13:47.089Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.a.310.blockDNS -t filter || iptables -F amnvpn.a.310.blockDNS -t filter
[2025-09-23 07:13:47.090Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -C amnvpn.anchors -j amnvpn.a.310.blockDNS -t filter 2> /dev/null ; then iptables -A amnvpn.anchors -j amnvpn.a.310.blockDNS -t filter; fi
[2025-09-23 07:13:47.090Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.310.blockDNS -t filter || iptables -F amnvpn.310.blockDNS -t filter
[2025-09-23 07:13:47.091Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.310.blockDNS -p udp --dport 53 -j REJECT -t filter
[2025-09-23 07:13:47.091Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.310.blockDNS -p tcp --dport 53 -j REJECT -t filter
[2025-09-23 07:13:47.092Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.a.310.blockDNS -t filter || ip6tables -F amnvpn.a.310.blockDNS -t filter
[2025-09-23 07:13:47.093Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip6tables -C amnvpn.anchors -j amnvpn.a.310.blockDNS -t filter 2> /dev/null ; then ip6tables -A amnvpn.anchors -j amnvpn.a.310.blockDNS -t filter; fi
[2025-09-23 07:13:47.093Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.310.blockDNS -t filter || ip6tables -F amnvpn.310.blockDNS -t filter
[2025-09-23 07:13:47.094Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.310.blockDNS -p udp --dport 53 -j REJECT -t filter
[2025-09-23 07:13:47.095Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.310.blockDNS -p tcp --dport 53 -j REJECT -t filter
[2025-09-23 07:13:47.095Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.a.300.allowLAN -t filter || iptables -F amnvpn.a.300.allowLAN -t filter
[2025-09-23 07:13:47.096Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -C amnvpn.anchors -j amnvpn.a.300.allowLAN -t filter 2> /dev/null ; then iptables -A amnvpn.anchors -j amnvpn.a.300.allowLAN -t filter; fi
[2025-09-23 07:13:47.096Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.300.allowLAN -t filter || iptables -F amnvpn.300.allowLAN -t filter
[2025-09-23 07:13:47.097Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.300.allowLAN -d 10.0.0.0/8 -j ACCEPT -t filter
[2025-09-23 07:13:47.097Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.300.allowLAN -d 169.254.0.0/16 -j ACCEPT -t filter
[2025-09-23 07:13:47.098Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.300.allowLAN -d 172.16.0.0/12 -j ACCEPT -t filter
[2025-09-23 07:13:47.098Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.300.allowLAN -d 192.168.0.0/16 -j ACCEPT -t filter
[2025-09-23 07:13:47.099Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.300.allowLAN -d 224.0.0.0/4 -j ACCEPT -t filter
[2025-09-23 07:13:47.099Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.300.allowLAN -d 255.255.255.255/32 -j ACCEPT -t filter
[2025-09-23 07:13:47.100Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.a.300.allowLAN -t filter || ip6tables -F amnvpn.a.300.allowLAN -t filter
[2025-09-23 07:13:47.100Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip6tables -C amnvpn.anchors -j amnvpn.a.300.allowLAN -t filter 2> /dev/null ; then ip6tables -A amnvpn.anchors -j amnvpn.a.300.allowLAN -t filter; fi
[2025-09-23 07:13:47.101Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.300.allowLAN -t filter || ip6tables -F amnvpn.300.allowLAN -t filter
[2025-09-23 07:13:47.101Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.300.allowLAN -d fc00::/7 -j ACCEPT -t filter
[2025-09-23 07:13:47.102Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.300.allowLAN -d fe80::/10 -j ACCEPT -t filter
[2025-09-23 07:13:47.102Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.300.allowLAN -d ff00::/8 -j ACCEPT -t filter
[2025-09-23 07:13:47.103Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.a.290.allowDHCP -t filter || iptables -F amnvpn.a.290.allowDHCP -t filter
[2025-09-23 07:13:47.103Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -C amnvpn.anchors -j amnvpn.a.290.allowDHCP -t filter 2> /dev/null ; then iptables -A amnvpn.anchors -j amnvpn.a.290.allowDHCP -t filter; fi
[2025-09-23 07:13:47.104Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.290.allowDHCP -t filter || iptables -F amnvpn.290.allowDHCP -t filter
[2025-09-23 07:13:47.104Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.290.allowDHCP -p udp -d 255.255.255.255 --sport 68 --dport 67 -j ACCEPT -t filter
[2025-09-23 07:13:47.105Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.a.290.allowDHCP -t filter || ip6tables -F amnvpn.a.290.allowDHCP -t filter
[2025-09-23 07:13:47.105Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip6tables -C amnvpn.anchors -j amnvpn.a.290.allowDHCP -t filter 2> /dev/null ; then ip6tables -A amnvpn.anchors -j amnvpn.a.290.allowDHCP -t filter; fi
[2025-09-23 07:13:47.105Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.290.allowDHCP -t filter || ip6tables -F amnvpn.290.allowDHCP -t filter
[2025-09-23 07:13:47.106Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.290.allowDHCP -p udp -d ff00::/8 --sport 546 --dport 547 -j ACCEPT -t filter
[2025-09-23 07:13:47.106Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.a.250.blockIPv6 -t filter || ip6tables -F amnvpn.a.250.blockIPv6 -t filter
[2025-09-23 07:13:47.107Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip6tables -C amnvpn.anchors -j amnvpn.a.250.blockIPv6 -t filter 2> /dev/null ; then ip6tables -A amnvpn.anchors -j amnvpn.a.250.blockIPv6 -t filter; fi
[2025-09-23 07:13:47.107Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.250.blockIPv6 -t filter || ip6tables -F amnvpn.250.blockIPv6 -t filter
[2025-09-23 07:13:47.108Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.250.blockIPv6 ! -o lo+ -j REJECT -t filter
[2025-09-23 07:13:47.108Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.a.200.allowVPN -t filter || iptables -F amnvpn.a.200.allowVPN -t filter
[2025-09-23 07:13:47.109Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -C amnvpn.anchors -j amnvpn.a.200.allowVPN -t filter 2> /dev/null ; then iptables -A amnvpn.anchors -j amnvpn.a.200.allowVPN -t filter; fi
[2025-09-23 07:13:47.109Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.200.allowVPN -t filter || iptables -F amnvpn.200.allowVPN -t filter
[2025-09-23 07:13:47.110Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.200.allowVPN -o amn0+ -j ACCEPT -t filter
[2025-09-23 07:13:47.110Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.200.allowVPN -o tun0+ -j ACCEPT -t filter
[2025-09-23 07:13:47.111Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.200.allowVPN -o tun2+ -j ACCEPT -t filter
[2025-09-23 07:13:47.111Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.a.200.allowVPN -t filter || ip6tables -F amnvpn.a.200.allowVPN -t filter
[2025-09-23 07:13:47.112Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip6tables -C amnvpn.anchors -j amnvpn.a.200.allowVPN -t filter 2> /dev/null ; then ip6tables -A amnvpn.anchors -j amnvpn.a.200.allowVPN -t filter; fi
[2025-09-23 07:13:47.112Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.200.allowVPN -t filter || ip6tables -F amnvpn.200.allowVPN -t filter
[2025-09-23 07:13:47.113Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.200.allowVPN -o amn0+ -j ACCEPT -t filter
[2025-09-23 07:13:47.113Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.200.allowVPN -o tun0+ -j ACCEPT -t filter
[2025-09-23 07:13:47.114Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.200.allowVPN -o tun2+ -j ACCEPT -t filter
[2025-09-23 07:13:47.114Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.a.120.blockNets -t filter || iptables -F amnvpn.a.120.blockNets -t filter
[2025-09-23 07:13:47.115Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -C amnvpn.anchors -j amnvpn.a.120.blockNets -t filter 2> /dev/null ; then iptables -A amnvpn.anchors -j amnvpn.a.120.blockNets -t filter; fi
[2025-09-23 07:13:47.115Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.120.blockNets -t filter || iptables -F amnvpn.120.blockNets -t filter
[2025-09-23 07:13:47.116Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.a.110.allowNets -t filter || iptables -F amnvpn.a.110.allowNets -t filter
[2025-09-23 07:13:47.116Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -C amnvpn.anchors -j amnvpn.a.110.allowNets -t filter 2> /dev/null ; then iptables -A amnvpn.anchors -j amnvpn.a.110.allowNets -t filter; fi
[2025-09-23 07:13:47.117Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.110.allowNets -t filter || iptables -F amnvpn.110.allowNets -t filter
[2025-09-23 07:13:47.118Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.a.100.blockAll -t filter || iptables -F amnvpn.a.100.blockAll -t filter
[2025-09-23 07:13:47.118Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -C amnvpn.anchors -j amnvpn.a.100.blockAll -t filter 2> /dev/null ; then iptables -A amnvpn.anchors -j amnvpn.a.100.blockAll -t filter; fi
[2025-09-23 07:13:47.118Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.100.blockAll -t filter || iptables -F amnvpn.100.blockAll -t filter
[2025-09-23 07:13:47.119Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.100.blockAll -j REJECT -t filter
[2025-09-23 07:13:47.120Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.a.100.blockAll -t filter || ip6tables -F amnvpn.a.100.blockAll -t filter
[2025-09-23 07:13:47.120Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip6tables -C amnvpn.anchors -j amnvpn.a.100.blockAll -t filter 2> /dev/null ; then ip6tables -A amnvpn.anchors -j amnvpn.a.100.blockAll -t filter; fi
[2025-09-23 07:13:47.121Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.100.blockAll -t filter || ip6tables -F amnvpn.100.blockAll -t filter
[2025-09-23 07:13:47.121Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.100.blockAll -j REJECT -t filter
[2025-09-23 07:13:47.122Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.a.100.transIp -t nat || iptables -F amnvpn.a.100.transIp -t nat
[2025-09-23 07:13:47.122Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -C amnvpn.anchors -j amnvpn.a.100.transIp -t nat 2> /dev/null ; then iptables -A amnvpn.anchors -j amnvpn.a.100.transIp -t nat; fi
[2025-09-23 07:13:47.123Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.100.transIp -t nat || iptables -F amnvpn.100.transIp -t nat
[2025-09-23 07:13:47.123Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.100.transIp -j MASQUERADE -t nat
[2025-09-23 07:13:47.124Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.a.100.transIp -t nat || ip6tables -F amnvpn.a.100.transIp -t nat
[2025-09-23 07:13:47.124Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip6tables -C amnvpn.anchors -j amnvpn.a.100.transIp -t nat 2> /dev/null ; then ip6tables -A amnvpn.anchors -j amnvpn.a.100.transIp -t nat; fi
[2025-09-23 07:13:47.125Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.100.transIp -t nat || ip6tables -F amnvpn.100.transIp -t nat
[2025-09-23 07:13:47.125Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.100.transIp -j MASQUERADE -t nat
[2025-09-23 07:13:47.126Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.a.100.tagPkts -t mangle || iptables -F amnvpn.a.100.tagPkts -t mangle
[2025-09-23 07:13:47.127Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -C amnvpn.anchors -j amnvpn.a.100.tagPkts -t mangle 2> /dev/null ; then iptables -A amnvpn.anchors -j amnvpn.a.100.tagPkts -t mangle; fi
[2025-09-23 07:13:47.127Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.100.tagPkts -t mangle || iptables -F amnvpn.100.tagPkts -t mangle
[2025-09-23 07:13:47.127Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.100.tagPkts -m cgroup --cgroup 0x567 -j MARK --set-mark 0x3211 -t mangle
[2025-09-23 07:13:47.128Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.a.100.tagPkts -t mangle || ip6tables -F amnvpn.a.100.tagPkts -t mangle
[2025-09-23 07:13:47.128Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip6tables -C amnvpn.anchors -j amnvpn.a.100.tagPkts -t mangle 2> /dev/null ; then ip6tables -A amnvpn.anchors -j amnvpn.a.100.tagPkts -t mangle; fi
[2025-09-23 07:13:47.129Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.100.tagPkts -t mangle || ip6tables -F amnvpn.100.tagPkts -t mangle
[2025-09-23 07:13:47.129Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.100.tagPkts -m cgroup --cgroup 0x567 -j MARK --set-mark 0x3211 -t mangle
[2025-09-23 07:13:47.130Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.a.100.vpnTunOnly -t raw || iptables -F amnvpn.a.100.vpnTunOnly -t raw
[2025-09-23 07:13:47.130Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -C amnvpn.anchors -j amnvpn.a.100.vpnTunOnly -t raw 2> /dev/null ; then iptables -A amnvpn.anchors -j amnvpn.a.100.vpnTunOnly -t raw; fi
[2025-09-23 07:13:47.131Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -N amnvpn.100.vpnTunOnly -t raw || iptables -F amnvpn.100.vpnTunOnly -t raw
[2025-09-23 07:13:47.131Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  iptables -A amnvpn.100.vpnTunOnly -j ACCEPT -t raw
[2025-09-23 07:13:47.132Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.a.100.vpnTunOnly -t raw || ip6tables -F amnvpn.a.100.vpnTunOnly -t raw
[2025-09-23 07:13:47.132Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip6tables -C amnvpn.anchors -j amnvpn.a.100.vpnTunOnly -t raw 2> /dev/null ; then ip6tables -A amnvpn.anchors -j amnvpn.a.100.vpnTunOnly -t raw; fi
[2025-09-23 07:13:47.133Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -N amnvpn.100.vpnTunOnly -t raw || ip6tables -F amnvpn.100.vpnTunOnly -t raw
[2025-09-23 07:13:47.133Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  ip6tables -A amnvpn.100.vpnTunOnly -j ACCEPT -t raw
[2025-09-23 07:13:47.134Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -L OUTPUT -n --line-numbers -t filter 2> /dev/null | awk 'int($1) == 1 && $2 == "amnvpn.anchors" { found=1 } END { if(found==1) { exit 0 } else { exit 1 } }' ; then iptables -I OUTPUT -j amnvpn.anchors -t filter && iptables -L OUTPUT -n --line-numbers -t filter 2> /dev/null | awk 'int($1) > 1 && $2 == "amnvpn.anchors" { print $1; exit }' | xargs iptables -t filter -D OUTPUT ; fi
[2025-09-23 07:13:47.134Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip6tables -L OUTPUT -n --line-numbers -t filter 2> /dev/null | awk 'int($1) == 1 && $2 == "amnvpn.anchors" { found=1 } END { if(found==1) { exit 0 } else { exit 1 } }' ; then ip6tables -I OUTPUT -j amnvpn.anchors -t filter && ip6tables -L OUTPUT -n --line-numbers -t filter 2> /dev/null | awk 'int($1) > 1 && $2 == "amnvpn.anchors" { print $1; exit }' | xargs ip6tables -t filter -D OUTPUT ; fi
[2025-09-23 07:13:47.135Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -L POSTROUTING -n --line-numbers -t nat 2> /dev/null | awk 'int($1) == 1 && $2 == "amnvpn.anchors" { found=1 } END { if(found==1) { exit 0 } else { exit 1 } }' ; then iptables -I POSTROUTING -j amnvpn.anchors -t nat && iptables -L POSTROUTING -n --line-numbers -t nat 2> /dev/null | awk 'int($1) > 1 && $2 == "amnvpn.anchors" { print $1; exit }' | xargs iptables -t nat -D POSTROUTING ; fi
[2025-09-23 07:13:47.135Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip6tables -L POSTROUTING -n --line-numbers -t nat 2> /dev/null | awk 'int($1) == 1 && $2 == "amnvpn.anchors" { found=1 } END { if(found==1) { exit 0 } else { exit 1 } }' ; then ip6tables -I POSTROUTING -j amnvpn.anchors -t nat && ip6tables -L POSTROUTING -n --line-numbers -t nat 2> /dev/null | awk 'int($1) > 1 && $2 == "amnvpn.anchors" { print $1; exit }' | xargs ip6tables -t nat -D POSTROUTING ; fi
[2025-09-23 07:13:47.136Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -L OUTPUT -n --line-numbers -t mangle 2> /dev/null | awk 'int($1) == 1 && $2 == "amnvpn.anchors" { found=1 } END { if(found==1) { exit 0 } else { exit 1 } }' ; then iptables -I OUTPUT -j amnvpn.anchors -t mangle && iptables -L OUTPUT -n --line-numbers -t mangle 2> /dev/null | awk 'int($1) > 1 && $2 == "amnvpn.anchors" { print $1; exit }' | xargs iptables -t mangle -D OUTPUT ; fi
[2025-09-23 07:13:47.136Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip6tables -L OUTPUT -n --line-numbers -t mangle 2> /dev/null | awk 'int($1) == 1 && $2 == "amnvpn.anchors" { found=1 } END { if(found==1) { exit 0 } else { exit 1 } }' ; then ip6tables -I OUTPUT -j amnvpn.anchors -t mangle && ip6tables -L OUTPUT -n --line-numbers -t mangle 2> /dev/null | awk 'int($1) > 1 && $2 == "amnvpn.anchors" { print $1; exit }' | xargs ip6tables -t mangle -D OUTPUT ; fi
[2025-09-23 07:13:47.137Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! iptables -L PREROUTING -n --line-numbers -t raw 2> /dev/null | awk 'int($1) == 1 && $2 == "amnvpn.anchors" { found=1 } END { if(found==1) { exit 0 } else { exit 1 } }' ; then iptables -I PREROUTING -j amnvpn.anchors -t raw && iptables -L PREROUTING -n --line-numbers -t raw 2> /dev/null | awk 'int($1) > 1 && $2 == "amnvpn.anchors" { print $1; exit }' | xargs iptables -t raw -D PREROUTING ; fi
[2025-09-23 07:13:47.137Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip6tables -L PREROUTING -n --line-numbers -t raw 2> /dev/null | awk 'int($1) == 1 && $2 == "amnvpn.anchors" { found=1 } END { if(found==1) { exit 0 } else { exit 1 } }' ; then ip6tables -I PREROUTING -j amnvpn.anchors -t raw && ip6tables -L PREROUTING -n --line-numbers -t raw 2> /dev/null | awk 'int($1) > 1 && $2 == "amnvpn.anchors" { print $1; exit }' | xargs ip6tables -t raw -D PREROUTING ; fi
[2025-09-23 07:13:47.137Z] [INFO] Amnezia LinuxFirewall : Should be setting up cgroup in /sys/fs/cgroup/net_cls/amnvpnexclusions/ for traffic splitting
[2025-09-23 07:13:47.138Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if [ ! -d /sys/fs/cgroup/net_cls/amnvpnexclusions/ ] ; then mkdir /sys/fs/cgroup/net_cls/amnvpnexclusions/ ; sleep 0.1 ; echo 0x567 > /sys/fs/cgroup/net_cls/amnvpnexclusions//net_cls.classid ; fi
[2025-09-23 07:13:47.138Z] [WARNING] Amnezia LinuxFirewall : ( 18446744073709551614 ) $  if ! ip rule list | grep -q 0x3211 ; then ip rule add from all fwmark 0x3211 lookup amnvpnrt pri 100 ; fi
LocalServer new connection
[2025-09-23 07:13:49.891Z] [DEBUG] Amnezia DaemonLocalServer : New connection received
[2025-09-23 07:13:49.892Z] [DEBUG] Amnezia DaemonLocalServerConnection : Connection created
[2025-09-23 07:13:49.892Z] [DEBUG] Amnezia DaemonLocalServerConnection : Read Data
[2025-09-23 07:13:49.892Z] [DEBUG] Amnezia DaemonLocalServerConnection : Command received: status
[2025-09-23 07:13:49.892Z] [DEBUG] Amnezia Daemon : Status request
[2025-09-23 07:13:49.892Z] [DEBUG] Amnezia DaemonLocalServerConnection : Read Data
[2025-09-23 07:13:49.892Z] [DEBUG] Amnezia DaemonLocalServerConnection : Command received: activate
[2025-09-23 07:13:49.892Z] [DEBUG] Amnezia Daemon : Activating interface
[2025-09-23 07:13:49.903Z] [DEBUG] Amnezia WireguardUtilsLinux : Created wireguard interface amn0
[2025-09-23 07:13:49.903Z] [DEBUG] Amnezia LinuxRouteMonitor : LinuxRouteMonitor created.
[2025-09-23 07:13:49.909Z] [DEBUG] Amnezia WireguardGo : ERROR: (amn0) 2025/09/23 10:13:49 IPC error -22: invalid UAPI device key: j1
[2025-09-23 07:13:49.909Z] [DEBUG] Amnezia WireguardGo : ERROR: (amn0) 2025/09/23 10:13:49 IPC error -22: invalid UAPI device key: j1
[2025-09-23 07:13:49.909Z] [ERROR] Amnezia WireguardUtilsLinux : Interface configuration failed: Unknown error -22
[2025-09-23 07:13:49.909Z] [ERROR] Amnezia Daemon : Interface creation failed.
[2025-09-23 07:13:49.909Z] [ERROR] Amnezia DaemonLocalServerConnection : Failed to activate the interface
^C
```

### Additional context

I've tried ``sudo /nix/store/13d7biwnl59rhljnqmv14q8c0njlgipq-amnezia-vpn-4.8.9.2/bin/AmneziaVPN-service``, and it works as intended.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250919.8eaee11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/081zspnjiwbq85jqhx89gkk2nbyrfg3y-source`


### Notify maintainers

@sund3RRR 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445442
