From: "staedoix" <staedoix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_amnezia-vpn_4.8.11.4_=E2=86=92_4.8.12.9?=
Date: Tue, 10 Mar 2026 10:52:09 +0000
Message-ID: <495029.c4030496955@nixpkgs.nixlore.dev>
In-Reply-To: <495029@nixpkgs.nixlore.dev>
References: <495029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495029#issuecomment-4030496955
X-GitHub-Login: staedoix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it's ok to report it here, but xray doesn't work. Downgrading nixpkgs to `6c9cb4ea29d06c706aac0a5ff98d490d27d3bbf7` commit (amnezia-vpn 4.8.11.4) resolved the issue for me.

Logs

Client logs
```
Updated website URL: "https://amnezia.org"
qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Connection already associated with an application ID")
Logger::setServiceLogsEnabled(): Logs transitioned to be  disabled
Started AmneziaVPN version 4.8.14.1 
NixOS 26.05 (Yarara) (x86_64)
SSL backend: OpenSSL 3.6.1 27 Jan 2026
VpnConfigurator::getDnsForConfig "1.1.1.1" "1.0.0.1"
"Trying to connect to VPN, server index is 4, container is amnezia-xray, route mode is" Settings::VpnOnlyForwardSites
"Site split tunneling is disabled, route mode is 0"
"App split tunneling is disabled, route mode is 0"
Gateway  192.168.1.254  for interface  wlp1s0
XrayProtocol::start()
[tun2socks]: "time=\"...\" level=info msg=\"[STACK] tun://tun2 <-> socks5://127.0.0.1:10808\"\n"
VpnProtocol::setConnectionState "Connected"
Connection state: 'Connected'
VpnConnection::onConnectionStateChanged: Successfully flushed DNS
failed to decrypt the data
XrayProtocol::stop()
Failed to delete tun
VpnProtocol::setConnectionState "Disconnected"
Connection state: 'Disconnected'
VpnConnection::onConnectionStateChanged: Successfully flushed DNS
VpnConnection::onConnectionStateChanged: Failed to clear saved routes
XrayProtocol::~XrayProtocol()
XrayProtocol::stop()
Failed to delete tun
Failed to stop xray
VpnProtocol::setConnectionState "Disconnected"
403
go to the next storage endpoint
404
go to the next storage endpoint
""
QNetworkReply::InternalServerError
"empty proxy url"
0
```
Maybe relevant parts of service logs
```
AmneziaVPN-service[2318]: Xray::startXray()
AmneziaVPN-service[2318]: Gateway  192.168.1.254  for interface  wlp1s0
AmneziaVPN-service[2318]: [xray] "[Warning] core: Xray 26.2.6 started\n"
AmneziaVPN-service[2318]: IpcServer new connection
AmneziaVPN-service[2318]: Kill process /nix/store/h9i4gsxd2fy8018dxm1myym6k8a9sdpv-tun2socks-2.5.2-c8f8cb5/bin/tun2socks
AmneziaVPN-service[37110]: pkill: pattern that searches for process name longer than 15 characters will result in zero matches
AmneziaVPN-service[37110]: Try `pkill -f' option to match against the complete command line.
AmneziaVPN-service[2318]: IpcServerProcess started,  "/nix/store/h9i4gsxd2fy8018dxm1myym6k8a9sdpv-tun2socks-2.5.2-c8f8cb5/bin/tun2socks" QList("-device", "tun://tun2", "-proxy", "socks5://127.0.0.1:10808")
AmneziaVPN-service[2318]: createTun start

...

AmneziaVPN-service[2318]: StartRoutingIpv6 OK
AmneziaVPN-service[2318]: deleteTun ret 0
AmneziaVPN-service[2318]: Xray::stopXray()
AmneziaVPN-service[2318]: Restarting nscd.service
AmneziaVPN-service[2318]: Flush dns completed
AmneziaVPN-service[2318]: route delete error: gw  10.33.0.2  ip  1.0.0.0  mask  255.0.0.0
AmneziaVPN-service[2318]: route delete error: gw  10.33.0.2  ip  2.0.0.0  mask  254.0.0.0
AmneziaVPN-service[2318]: route delete error: gw  10.33.0.2  ip  4.0.0.0  mask  252.0.0.0
AmneziaVPN-service[2318]: route delete error: gw  10.33.0.2  ip  8.0.0.0  mask  248.0.0.0
AmneziaVPN-service[2318]: route delete error: gw  10.33.0.2  ip  16.0.0.0  mask  240.0.0.0
AmneziaVPN-service[2318]: route delete error: gw  10.33.0.2  ip  32.0.0.0  mask  224.0.0.0
AmneziaVPN-service[2318]: route delete error: gw  10.33.0.2  ip  64.0.0.0  mask  192.0.0.0
AmneziaVPN-service[2318]: route delete error: gw  10.33.0.2  ip  128.0.0.0  mask  128.0.0.0
AmneziaVPN-service[2318]: route delete error: gw  10.33.0.2  ip  1.1.1.1  mask  255.255.255.255
AmneziaVPN-service[2318]: route delete error: gw  10.33.0.2  ip  1.0.0.1  mask  255.255.255.255

...

AmneziaVPN-service[2318]: StartRoutingIpv6 OK
AmneziaVPN-service[2318]: deleteTun ret 0
AmneziaVPN-service[2318]: Xray::stopXray()
AmneziaVPN-service[2318]: [xray] failed to stop:  core: failed to close all features > core: app/proxyman/inbound: failed to close all handlers > app/proxyman/inbound: app/proxyman/inbound: failed to close all resources > multierr: app/proxyman/inbound: failed to close all resources > app/proxyman/inbound: close tcp 127.0.0.1:10808: use of closed network connection |
```
