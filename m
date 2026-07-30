From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad: auto_connect fails due to missing $MULLVAD_RESOURCE_DIR
Date: Thu, 30 Jul 2026 05:48:01 +0000
Message-ID: <533367.c5127098905@nixpkgs.nixlore.dev>
In-Reply-To: <533367@nixpkgs.nixlore.dev>
References: <533367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533367#issuecomment-5127098905
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you check if this is still an issue? We should now ship `relays.json` correctly.

I renewed my subscription today and was able to again test the build. Unfortunately, the issue appears to persist with `2026.3`.

```console
System information:
...
kernel: 7.1.4-zen1
mullvad-product-version: 2026.3
nm: 1.56.0
os: Linux NixOS 26.05 (Yarara)
systemd: systemd 260 (260.2)
...
====================
Log: /var/log/mullvad-vpn/daemon.log
====================
[2026-07-29 22:35:09.741]  INFO mullvad_daemon::version: Starting mullvad-daemon - 2026.3 
[2026-07-29 22:35:09.741]  INFO mullvad_daemon: Logging to /var/log/mullvad-vpn/daemon.log
[2026-07-29 22:35:09.742]  INFO mullvad_daemon::settings: Loading settings from /etc/mullvad-vpn/settings.json
[2026-07-29 22:35:09.742] ERROR mullvad_daemon::relay_list::parsed_relays: Failed to load bundled relays: Failed to open relay cache file
[2026-07-29 22:35:09.742] ERROR mullvad_daemon::relay_list::parsed_relays: Failed to load cached relays: Failed to open relay cache file
[2026-07-29 22:35:09.742] ERROR mullvad_daemon: Failed to open relay cache file
[2026-07-29 22:35:09.742]  INFO mullvad_daemon::management_interface: Management interface listening on /var/run/mullvad-vpn
[2026-07-29 22:35:09.743]  INFO mullvad_daemon::account_history: Opening account history file in /etc/mullvad-vpn/account-history.json
[2026-07-29 22:35:09.745]  INFO mullvad_daemon: Automatically connecting since auto-connect is turned on
[2026-07-29 22:35:09.766]  INFO mullvad_daemon::api: Initial offline state - offline
[2026-07-29 22:35:09.768]  WARN mullvad_daemon::version::check: Error: Unable to load cached version info
Caused by: Failed to open app version cache file for reading
Caused by: No such file or directory (os error 2)
[2026-07-29 22:35:09.768]  INFO talpid_core::firewall: Applying firewall policy: Blocked. Allowing LAN. Allowing endpoint: [REDACTED]:443/TCP
[2026-07-29 22:35:09.820]  INFO mullvad_daemon: Blocking all network connections, reason: This device is offline, no tunnels can be established
[2026-07-29 22:35:12.870]  INFO mullvad_daemon::api: Detecting changes to offline state - Online(Ipv6)
[2026-07-29 22:35:12.870]  INFO talpid_dns: Resetting DNS
[2026-07-29 22:35:12.870] ERROR mullvad_api::rest: Error: HTTP request failed
Caused by: Legacy hyper error
Caused by: client error (Connect)
Caused by: Network is unreachable (os error 101)
[2026-07-29 22:35:12.870] ERROR mullvad_relay_selector::relay_selector: Failed to get bridge: No bridges matching current constraints
[2026-07-29 22:35:12.870]  WARN mullvad_daemon::api: Could not select a Mullvad bridge
[2026-07-29 22:35:12.870]  INFO mullvad_api::access_mode: A new API access method has been selected: Mullvad Bridges
[2026-07-29 22:35:12.870] ERROR mullvad_daemon::tunnel: Error: Failed to generate tunnel parameters
Caused by: Failed to select a matching relay
Caused by: No relays matching current exit constraints: ExitConstraints { location: Only(Location(Country("se"))), providers: Any, ownership: Any }
[2026-07-29 22:35:12.870]  INFO talpid_core::firewall: Applying firewall policy: Blocked. Allowing LAN. Allowing endpoint: [REDACTED]:443/TCP
[2026-07-29 22:35:12.870] ERROR mullvad_api::rest: Error: HTTP request failed
Caused by: Legacy hyper error
Caused by: client error (Connect)
Caused by: Network is unreachable (os error 101)
[2026-07-29 22:35:12.870] ERROR mullvad_api::rest: Error: HTTP request failed
Caused by: Legacy hyper error
Caused by: client error (Connect)
Caused by: Network is unreachable (os error 101)
[2026-07-29 22:35:12.894]  INFO mullvad_daemon: Blocking all network connections, reason: Failure to generate tunnel parameters: Failure to select a matching exit tunnel relay
[2026-07-29 22:35:13.120]  INFO mullvad_daemon::api: Detecting changes to offline state - Online(Ipv4AndIpv6)
...
```
