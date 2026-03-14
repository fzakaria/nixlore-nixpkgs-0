From: "liveifsh" <liveifsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amnezia-vpn: QT error when opening main screen, no connections are possible
Date: Sat, 14 Mar 2026 08:52:58 +0000
Message-ID: <499780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499780
X-GitHub-Login: liveifsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After updating amnezia-vpn client to current nixpkgs-unstable version (4.8.14.1), the main app screen is blank. There is a qt error logged:

`QQmlComponent: Component is not ready
qrc:/ui/qml/Pages2/PageStart.qml:249:5: QML StackViewType: push: qrc:/ui/qml/Pages2/PageHome.qml:504 ApiPremV1MigrationDrawer is not a type`

Each time I click on the home icon this message is printed

Background server is running without errors

### Steps to reproduce

Open AmneziaVPN client app

### Expected behaviour

Main screen shows a list of servers to connect to, like it used to be

### Screenshots

https://github.com/user-attachments/assets/5118fe4e-4e1b-471c-a33b-1b2d46ed81d0

https://github.com/user-attachments/assets/c62f8c8f-2070-4ebe-a6cf-e04ffa43d388

### Relevant log output
```console
Logs from AmneziaVPN client
`
QSystemTrayIcon::setVisible: No Icon set
Updated website URL: "https://amnezia.org"
QQmlComponent: Component is not ready
qrc:/ui/qml/Pages2/PageStart.qml:249:5: QML StackViewType: push: qrc:/ui/qml/Pages2/PageHome.qml:504 ApiPremV1MigrationDrawer is not a type
Logger::setServiceLogsEnabled(): Logs transitioned to be  disabled
Started AmneziaVPN version 4.8.14.1
NixOS 26.05 (Yarara) (x86_64)
SSL backend: OpenSSL 3.6.1 27 Jan 2026
QQmlComponent: Component is not ready
qrc:/ui/qml/Pages2/PageStart.qml:249:5: QML StackViewType: replace: qrc:/ui/qml/Pages2/PageHome.qml:504 ApiPremV1MigrationDrawer is not a type
QQmlComponent: Component is not ready
qrc:/ui/qml/Pages2/PageStart.qml:249:5: QML StackViewType: replace: qrc:/ui/qml/Pages2/PageHome.qml:504 ApiPremV1MigrationDrawer is not a type
QQmlComponent: Component is not ready
qrc:/ui/qml/Pages2/PageStart.qml:249:5: QML StackViewType: replace: qrc:/ui/qml/Pages2/PageHome.qml:504 ApiPremV1MigrationDrawer is not a type
QQmlComponent: Component is not ready
qrc:/ui/qml/Pages2/PageStart.qml:249:5: QML StackViewType: replace: qrc:/ui/qml/Pages2/PageHome.qml:504 ApiPremV1MigrationDrawer is not a type
QQmlComponent: Component is not ready
`

Logs from AmneziaVPN systemd service running in background
`
Mar 14 11:50:42 livefish-laptop systemd[1]: Started AmneziaVPN Service.
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: Started as system service
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:42.594Z] [DEBUG] Amnezia Daemon : Daemon created
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:42.594Z] [DEBUG] Amnezia LinuxDaemon : Daemon created
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:42.594Z] [DEBUG] Amnezia WireguardUtilsLinux : WireguardUtilsLinux created.
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:42.594Z] [DEBUG] Amnezia DnsUtilsLinux : DnsUtilsLinux created.
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:42.598Z] [DEBUG] Amnezia IPUtilsLinux : IPUtilsLinux created.
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:42.598Z] [DEBUG] Amnezia DaemonLocalServer : /var/run/amneziavpn seems to be usable
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:42.598Z] [DEBUG] Amnezia DaemonLocalServer : Server path: /var/run/amneziavpn/daemon.socket
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:42.598Z] [DEBUG] Amnezia NetworkWatcher : Initialize NetworkWatcher
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:42.598Z] [DEBUG] Amnezia LinuxNetworkWatcher : initialize
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:42.598Z] [DEBUG] Amnezia NetworkWatcher : Starting NetworkWatcher for sleep/wake monitoring
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:42.598Z] [DEBUG] Amnezia NetworkWatcher : About to call m_impl->start()
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:42.598Z] [DEBUG] Amnezia LinuxNetworkWatcher : actived
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:42.598Z] [DEBUG] Amnezia NetworkWatcher : m_impl->start() completed successfully
Mar 14 11:50:42 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:42.598Z] [DEBUG] Amnezia LinuxNetworkWatcherWorker : Checking devices
Mar 14 11:50:44 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:44.701Z] [DEBUG] Amnezia LinuxNetworkWatcherWorker : initialize
Mar 14 11:50:44 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:44.702Z] [DEBUG] Amnezia LinuxNetworkWatcherWorker : Retrieving the list of wifi network devices from NetworkManager
Mar 14 11:50:44 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:44.711Z] [DEBUG] Amnezia LinuxNetworkWatcherWorker : Found a wifi device: /org/freedesktop/NetworkManager/Devices/3
Mar 14 11:50:44 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:44.715Z] [DEBUG] Amnezia LinuxNetworkWatcherWorker : Checking devices
Mar 14 11:50:44 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:44.741Z] [DEBUG] Amnezia LinuxNetworkWatcherWorker : Properties changed for interface org.freedesktop.NetworkManager.Device.Wireless
Mar 14 11:50:44 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:44.741Z] [DEBUG] Amnezia LinuxNetworkWatcherWorker : Access point did not changed. Ignoring the changes
Mar 14 11:50:45 livefish-laptop AmneziaVPN-service[14240]: LocalServer new connection
Mar 14 11:50:50 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:50.747Z] [DEBUG] Amnezia LinuxNetworkWatcherWorker : Properties changed for interface org.freedesktop.NetworkManager.Device.Wireless
Mar 14 11:50:50 livefish-laptop AmneziaVPN-service[14240]: [2026-03-14 08:50:50.747Z] [DEBUG] Amnezia LinuxNetworkWatcherWorker : Access point did not changed. Ignoring the changes
`
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.6, NixOS, 26.05 (Yarara), 26.05.20260312.fe416aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/mwcrzj9jvaynxp7qdv6cijl2sid61bbk-source`

### Notify maintainers

@sund3RRR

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
GitHub: https://github.com/NixOS/nixpkgs/issues/499780
