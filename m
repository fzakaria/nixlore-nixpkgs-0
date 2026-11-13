From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nordvpn: add meshnet support
Date: Fri, 13 Nov 2026 16:58:54 +0000
Message-ID: <576413.c6859488078@nixpkgs.nixlore.dev>
In-Reply-To: <576413@nixpkgs.nixlore.dev>
References: <576413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576413#issuecomment-6859488078
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
DEVICE: machine running this PR's changes
PEER: another nordvpn meshnet peer
```
**Setup**

1. [x] On DEVICE: Set protocol to nordlynx, connect
   ```
   nordvpn set protocol nordlynx
   nordvpn connect
   ```
2. [x] On DEVICE: Set meshnet on
   ```
   nordvpn set mesh on
   ```
3. [x] On DEVICE: List meshnet peers
   ```
   nordvpn mesh peer list
   ```
4. [x] On DEVICE: Turn off meshnet, verify list fails
   ```
   nordvpn set mesh off
   nordvpn mesh peer list
   # error
   ```
5. [x] On DEVICE: Turn meshnet back on, set alias, confirm alias
   ```
   nordvpn set mesh on
   nordvpn mesh set nick <DEVICE-ALIAS>
   nordvpn mesh peer list
   # shows <DEVICE-ALIAS>
   ```
(presumes DEVICE connected to meshnet)

6. [x] On DEVICE: deny incoming, routing, local, fileshare for PEER
   ```
   nordvpn mesh peer incoming deny <PEER>
   nordvpn mesh peer routing deny <PEER>
   nordvpn mesh peer local deny <PEER>
   nordvpn mesh peer fileshare deny <PEER>

   nordvpn mesh peer list
   # verify all four show denied
   ```
**Incoming** (presumes DEVICE denies PEER for incoming)

7. [x] On PEER: Attempt ping to DEVICE, should fail
   ```
   ping <DEVICE-ALIAS>
   # no reply
   ```
8. [x] On DEVICE: Allow incoming PEER
   ```
   nordvpn mesh peer incoming allow <PEER>
   ```
9. [x] On PEER: ping DEVICE
   ```
   ping <DEVICE-ALIAS>
   ```
**Fileshare** (presumes DEVICE denies PEER for fileshare)

10. [x] On PEER: Attempt to send file to DEVICE, should fail
    ```
    nordvpn fileshare send <DEVICE-ALIAS> <PATH>
    # error
    ```
11. [x] On DEVICE: Allow fileshare PEER
    ```
    nordvpn mesh peer fileshare allow <PEER>
    ```
12. [x] On PEER: Send file to DEVICE
    ```
    nordvpn fileshare send <DEVICE-ALIAS> <PATH>
    ```
    On DEVICE:
    ```
    nordvpn fileshare list
    nordvpn fileshare accept <transfer-id>
    ```
13. [x] On PEER: Allow fileshare DEVICE
    ```
    nordvpn mesh peer fileshare allow <DEVICE-ALIAS>
    ```
14. [x] On DEVICE: Send file to PEER
    ```
    nordvpn fileshare send <PEER> <PATH>
    ```
    On PEER:
    ```
    nordvpn fileshare list
    nordvpn fileshare accept <transfer-id>
    ```
**Routing** (presumes DEVICE denies PEER for routing; PEER on a different network)

15. [x] On PEER: Attempt connect to DEVICE, should fail
    ```
    nordvpn mesh peer connect <DEVICE-ALIAS>
    # error
    ```
16. [x] On DEVICE: Allow routing PEER
    ```
    nordvpn mesh peer routing allow <PEER>
    ```
17. [x] On PEER: Check IP address
    ```
    curl ifconfig.me
    ```
18. [x] On DEVICE: Check IP address
    ```
    curl ifconfig.me
    ```
19. [x] On PEER: Connect to DEVICE
    ```
    nordvpn mesh peer connect <DEVICE-ALIAS>
    ```
20. [x] On PEER: Verify IP changed, matches DEVICE
    ```
    curl ifconfig.me
    ```
**Local network** (presumes PEER connected to DEVICE)

21. [x] On PEER: Attempt to access device on DEVICE's LAN (e.g. router), should fail
    ```
    ping <local-device-ip>
    # error
    ```
22. [x] On DEVICE: Allow local PEER, set lan-discovery on
    ```
    nordvpn mesh peer local allow <PEER>
    nordvpn set lan-discovery on
    ```
23. [x] On PEER: Verify access to device on DEVICE's LAN
    ```
    ping <local-device-ip>
    ```
**SSH**

24. [x] On DEVICE: ssh to PEER
    ```
    ssh <user>@<PEER>
    ```
    (Use sshd config snippet on PEER. See PR's description)

**VPN Connection**

25. [x] Connect with OpenVPN and NordLynx via CLI
    ```
    nordvpn set protocol openvpn_tcp && nordvpn c && curl ipinfo.io
    nordvpn set protocol openvpn_udp && nordvpn c && curl ipinfo.io
    nordvpn set protocol nordlynx && nordvpn c && curl ipinfo.io
    ```
26. [x] Connect via nordvpn GUI

@novalkun @getreu please verify meshnet and basic nordvpn functionality using this test protocol. You do not need to include the entire document in your comment: stating that everything works when tested per the protocol should work, or mention any sections you skipped.
