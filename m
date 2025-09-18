From: "smpl" <smpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: cant connect to amneziawg protocol
Date: Thu, 18 Sep 2025 19:56:26 +0000
Message-ID: <444094.c3309439666@nixpkgs.nixlore.dev>
In-Reply-To: <444094@nixpkgs.nixlore.dev>
References: <444094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444094#issuecomment-3309439666
X-GitHub-Login: smpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try downgrade to 4.8.9.2 and problem still reproduce

via overlay

```
$ cat /etc/nixos/overlay/amnezia-vpn.nix
final: prev: {
  amnezia-vpn = prev.amnezia-vpn.overrideAttrs (old: {
    version = "4.8.9.2";
    src = prev.fetchFromGitHub {
      owner = "amnezia-vpn";
      repo = "amnezia-client";
      tag = "4.8.9.2";
      hash = "sha256-UavKtAwnEa+Ym1a7XzC3JPDLovqggjsav4q2MiYUxbI="; # 4.8.9.2 version
      fetchSubmodules = true;
    };
  });
}
```

logs after reboot:

app:
```
$ AmneziaVPN
QSystemTrayIcon::setVisible: No Icon set
IpcClient::init succeed
Started AmneziaVPN version 4.8.9.2
NixOS 25.11 (Xantusia) (x86_64)
SSL backend: OpenSSL 3.5.1 1 Jul 2025
qt.text.font.db: OpenType support missing for "PT Root UI VF", script 11
qt.text.font.db: OpenType support missing for "PT Root UI VF", script 11
VpnConfigurator::getDnsForConfig "172.29.172.254" "1.0.0.1"
"Trying to connect to VPN, server index is 0, container is amnezia-awg"
IpcClient::init succeed
"Site split tunneling is disabled, route mode is 0"
"App split tunneling is disabled, route mode is 0"
Amnezia "LocalSocketController" "Initializing"
Amnezia "LocalSocketController" "Connecting to: /var/run/amneziavpn/daemon.socket"
Amnezia "LocalSocketController" "Daemon connected"
Amnezia "LocalSocketController" "Check status"
Amnezia "LocalSocketController" "Reading"
Amnezia "LocalSocketController" "Parse command: status"
Amnezia "LocalSocketController" "Reading"
Amnezia "LocalSocketController" "Parse command: disconnected"
```

service:

```
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: LocalServer new connection
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "DaemonLocalServer" "New connection received"
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "DaemonLocalServerConnection" "Connection created"
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "DaemonLocalServerConnection" "Read Data"
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "DaemonLocalServerConnection" "Command received: status"
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "Daemon" "Status request"
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "DaemonLocalServerConnection" "Read Data"
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "DaemonLocalServerConnection" "Command received: activate"
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "Daemon" "Activating interface"
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "WireguardUtilsLinux" "Created wireguard interface amn0"
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "LinuxRouteMonitor" "LinuxRouteMonitor created."
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "WireguardGo" "ERROR: (amn0) 2025/09/19 00:53:24 IPC error -22: invalid UAPI device key: j1"
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "WireguardGo" "ERROR: (amn0) 2025/09/19 00:53:24 IPC error -22: invalid UAPI device key: j1"
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "WireguardUtilsLinux" "Interface configuration failed: Unknown error -22"
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "Daemon" "Interface creation failed."
сен 19 00:53:24 desktop AmneziaVPN-service[1356]: Amnezia "DaemonLocalServerConnection" "Failed to activate the interface"
```

looks like not depends on version, server is working via android  app.
