From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: add D-Bus policy to access wpa_supplicant
Date: Mon, 06 Apr 2026 11:45:17 +0000
Message-ID: <482749.c4192060454@nixpkgs.nixlore.dev>
In-Reply-To: <482749@nixpkgs.nixlore.dev>
References: <482749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482749#issuecomment-4192060454
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I digged through this a bit today, and wasn't able to reproduce D-Bus policy issues, suggesting the D-Bus policy installed and referenced above /does/ work:

Some notes about my setup:

 - I'm using GNOME, which enables geoclue. There is a `geoclue.service` system-wide, dbus-activated service running.
 - I'm running NetworkManager. I switched NetworkManager back to the `wpa_supplicant` backend to debug this (was using iwd before, but seems that's not fully (?) supported).
 - I disabled other geoclue sources that try to talk to ModemManager / modems / gps, as I have a 4G modem in there and I saw random attempts to talk to them while stracing (`services.geoclue2.enable{3G,CDMA,ModemGPS,Nmea} = false;`)
 - I ran `libexec/geoclue-2.0/demos/where-am-i` from `geoclue2-with-demo-agent`, alongside with `libexec/geoclue-2.0/demos/agent` as my flokli user. Technically I would have expected my GNOME install to come with an agent that actually asks me, but that's another issue to debug, and running anything as a local user shouldn't workaround system-wide missing D-Bus policies.

For me, geoclue is able to query for the surrounding wifi networks, and `where-am-i` reports back:

```
❯ result/libexec/geoclue-2.0/demos/where-am-i
Client object: /org/freedesktop/GeoClue2/Client/2

New location:
Latitude:    28.999849°
Longitude:   -13.489019°
Accuracy:    50.000000 meters
Speed:       0.000000 meters/second
Description: WiFi
Timestamp:   Mo 06 Apr 2026 12:43:10 WEST (1775475790 seconds since the Epoch)

New location:
Latitude:    28.999849°
Longitude:   -13.489019°
Accuracy:    50.000000 meters
Speed:       0.000000 meters/second
Description: WiFi
Timestamp:   Mo 06 Apr 2026 12:43:24 WEST (1775475804 seconds since the Epoch)

New location:
Latitude:    28.999849°
Longitude:   -13.489019°
Accuracy:    50.000000 meters
Speed:       0.000000 meters/second
Description: WiFi
Timestamp:   Mo 06 Apr 2026 12:43:36 WEST (1775475816 seconds since the Epoch)
```

```
Apr 06 12:43:08 gpd geoclue[913952]: Service now in use
Apr 06 12:43:08 gpd geoclue[913952]: Number of connected clients: 1
Apr 06 12:43:08 gpd geoclue[913952]: 'geoclue-where-am-i' not in configuration
Apr 06 12:43:08 gpd geoclue[913952]: requested accuracy level: 8. Max accuracy level allowed by agent: 8
Apr 06 12:43:08 gpd geoclue[913952]: 'geoclue-where-am-i' not in configuration
Apr 06 12:43:08 gpd geoclue[913952]: GClueLocator now active
Apr 06 12:43:08 gpd geoclue[913952]: GClueWifi now active
Apr 06 12:43:08 gpd geoclue[913952]: Connecting cache prune timeout
Apr 06 12:43:08 gpd geoclue[913952]: Starting WiFi scan…
Apr 06 12:43:08 gpd geoclue[913952]: 'geoclue-where-am-i' started.
Apr 06 12:43:08 gpd geoclue[913952]: Got WiFi AP 'kiosko'
Apr 06 12:43:08 gpd geoclue[913952]: WiFi AP 'kiosko' added.
Apr 06 12:43:08 gpd geoclue[913952]: Got WiFi AP 'ANA IRIS PITERAS'
Apr 06 12:43:08 gpd geoclue[913952]: WiFi AP 'ANA IRIS PITERAS' added.
Apr 06 12:43:08 gpd geoclue[913952]: SSID for WiFi AP '54:ec:b0:01:28:52' missing or has '_nomap' suffix., Ignoring..
Apr 06 12:43:08 gpd geoclue[913952]: Got WiFi AP 'ANA IRIS PITERAS'
Apr 06 12:43:08 gpd geoclue[913952]: WiFi AP '78:29:ed:dc:41:34' has very low strength (-91 dBm), ignoring for now…
Apr 06 12:43:08 gpd geoclue[913952]: Got WiFi AP 'kiosko'
Apr 06 12:43:08 gpd geoclue[913952]: WiFi AP 'kiosko' added.
Apr 06 12:43:08 gpd geoclue[913952]: Got WiFi AP 'SUN2000-TA22A0293550'
Apr 06 12:43:08 gpd geoclue[913952]: WiFi AP '08:79:8c:d5:0a:33' has very low strength (-93 dBm), ignoring for now…
Apr 06 12:43:08 gpd geoclue[913952]: Got WiFi AP 'ANA IRIS PITERAS PLUS'
Apr 06 12:43:08 gpd geoclue[913952]: WiFi AP 'ANA IRIS PITERAS PLUS' added.
Apr 06 12:43:08 gpd geoclue[913952]: Got WiFi AP 'ANA IRIS PITERAS'
Apr 06 12:43:08 gpd geoclue[913952]: WiFi AP 'ANA IRIS PITERAS' added.
Apr 06 12:43:08 gpd geoclue[913952]: Got WiFi AP 'MOVISTAR-WIFI6-CA38'
Apr 06 12:43:08 gpd geoclue[913952]: WiFi AP 'MOVISTAR-WIFI6-CA38' added.
Apr 06 12:43:08 gpd geoclue[913952]: Got WiFi AP 'Rowell wifi'
Apr 06 12:43:08 gpd geoclue[913952]: WiFi AP 'Rowell wifi' added.
Apr 06 12:43:08 gpd geoclue[913952]: Got WiFi AP 'MOVISTAR_DFF0'
Apr 06 12:43:08 gpd geoclue[913952]: WiFi AP 'MOVISTAR_DFF0' added.
Apr 06 12:43:08 gpd geoclue[913952]: Got WiFi AP 'OLITA_PLUS'
Apr 06 12:43:08 gpd geoclue[913952]: WiFi AP '48:fd:8e:f3:09:24' has very low strength (-92 dBm), ignoring for now…
Apr 06 12:43:08 gpd geoclue[913952]: Got WiFi AP 'MOVISTAR-WIFI6-CA38'
Apr 06 12:43:08 gpd geoclue[913952]: WiFi AP 'MOVISTAR-WIFI6-CA38' added.
Apr 06 12:43:08 gpd geoclue[913952]: Failed to claim IIO proxy compass: GDBus.Error:org.freedesktop.DBus.Error.AccessDenied: Not Authorized: Sensor claim not allowed
Apr 06 12:43:09 gpd geoclue[913952]: WiFi AP 'kiosko' removed.
Apr 06 12:43:09 gpd geoclue[913952]: WiFi AP 'MOVISTAR-WIFI6-CA38' removed.
Apr 06 12:43:09 gpd geoclue[913952]: WiFi AP 'Rowell wifi' removed.
Apr 06 12:43:09 gpd geoclue[913952]: WiFi scan done, next scheduled in 10 seconds
Apr 06 12:43:09 gpd geoclue[913952]: WiFi AP 'ANA IRIS PITERAS' added.
Apr 06 12:43:10 gpd geoclue[913952]: WiFi BSS list changed, refreshing location…
Apr 06 12:43:10 gpd geoclue[913952]: Cache miss for key (99, '', 0, 0, [[0x2c, 0x96, 0x82, 0x96, 0xca, 0x3f], [0x54, 0xec, 0xb0, 0x01, 0x28, 0x51], [0x66, 0x29, 0xed, 0xdc, 0x41, 0x41], [0x70, 0x4f, 0x57, 0xd5, 0xbc, 0xed], [0x78, 0x29, 0xed, 0xdc, 0x41, 0x34], [0x78, 0x29, 0xed, 0xdc, 0x41, 0x41], [0xa6, 0x97, 0x33, 0x0d, 0xdf, 0xfe]])
Apr 06 12:43:10 gpd geoclue[913952]: Sending following request to 'https://api.beacondb.net/v1/geolocate':
                                     {"wifiAccessPoints":[{"macAddress":"78:29:ed:dc:41:34","signalStrength":-64,"age":0},{"macAddress":"70:4f:57:d5:bc:ed","signalStrength":-60,"age":0},{"macAddress":"2c:96:82:96:ca:3f","signalStrength":-88,"age":0},{"macAddress":"66:29:ed:dc:41:41","signalStrength":-70,"age":14000},{"macAddress":"54:ec:b0:01:28:51","signalStrength":-72,"age":0},{"macAddress":"78:29:ed:dc:41:41","signalStrength":-70,"age":14000},{"macAddress":"a6:97:33:0d:df:fe","signalStrength":-89,"age":14000}]}
Apr 06 12:43:10 gpd geoclue[913952]: [SESSION QUEUE] [0x558942966790] [STARTING] Processing item, paused=0 state=0
Apr 06 12:43:10 gpd geoclue[913952]: g_socket_client_connect_async: starting new g_socket_client_connect_async() with GTask 0x5589404412b0 and GSocketClientAsyncConnectData 0x55894293cc20
Apr 06 12:43:10 gpd geoclue[913952]: GSocketClient: Starting new address enumeration
Apr 06 12:43:10 gpd geoclue[913952]: GSocketClient: Address enumeration succeeded
Apr 06 12:43:10 gpd geoclue[913952]: g_socket_client_enumerator_callback: starting connection attempt 0x55894294a650 for GSocketClientAsyncConnectData 0x55894293cc20
Apr 06 12:43:10 gpd geoclue[913952]: GSocketClient: Starting TCP connection attempt
Apr 06 12:43:10 gpd geoclue[913952]: GSocketClient: TCP connection successful
Apr 06 12:43:10 gpd geoclue[913952]: GSocketClient: Starting application layer connection
Apr 06 12:43:10 gpd geoclue[913952]: GSocketClient: Connection successful!
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S0] [-] [SEND] [SETTINGS] stream_id=0
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S0] [-] [SEND] [WINDOW_UPDATE] stream_id=0 increment=15663105
Apr 06 12:43:10 gpd geoclue[913952]: [SESSION QUEUE] [0x558942966790] [CONNECTED] Processing item, paused=0 state=2
Apr 06 12:43:10 gpd geoclue[913952]: [SESSION QUEUE] [0x558942966790] [READY] Processing item, paused=0 state=4
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [NONE] [SESSION] Request made for api.beacondb.net/v1/geolocate
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [NONE] [SESSION] State NONE -> WRITE_HEADERS
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [WRITE_HEADERS] [SEND] [HEADERS] stream_id=1, category=REQUEST finished=1
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [WRITE_HEADERS] [SEND_BODY] stream_id=1, paused=0
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [WRITE_HEADERS] [SEND_BODY] Read 482, EOF
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [WRITE_HEADERS] [SESSION] State WRITE_HEADERS -> WRITE_DATA
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [WRITE_DATA] [SEND] [DATA] stream_id=1, bytes=482, finished=1
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [WRITE_DATA] [SESSION] State WRITE_DATA -> WRITE_DONE
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S0] [-] [RECV] [SETTINGS] Beginning: stream_id=0
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S0] [-] [RECV] [SETTINGS] Received: stream_id=0, flags=0
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S0] [-] [RECV] [WINDOW_UPDATE] Beginning: stream_id=0
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S0] [-] [RECV] [WINDOW_UPDATE] Received: stream_id=0, flags=0
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S0] [-] [RECV] WINDOW_UPDATE: increment=2147418112, total=2147483165
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S0] [-] [RECV] [SETTINGS] Beginning: stream_id=0
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S0] [-] [RECV] [SETTINGS] Received: stream_id=0, flags=1
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [WRITE_DONE] [RECV] [WINDOW_UPDATE] Beginning: stream_id=1
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [WRITE_DONE] [RECV] [WINDOW_UPDATE] Received: stream_id=1, flags=0
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [WRITE_DONE] [RECV] WINDOW_UPDATE: increment=2147418111, total=2147483165
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S0] [-] [SEND] [SETTINGS] stream_id=0
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [WRITE_DONE] [RECV] [HEADERS] Beginning: stream_id=1
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [WRITE_DONE] [SESSION] State WRITE_DONE -> READ_HEADERS
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [READ_HEADERS] [RECV] [HEADERS] Received: stream_id=1, flags=4
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [READ_HEADERS] [HEADERS] category=RESPONSE status=200
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [READ_HEADERS] [RECV] [DATA] Beginning: stream_id=1
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [READ_HEADERS] [SESSION] State READ_HEADERS -> READ_DATA_START
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [READ_DATA_START] [DATA] Received chunk, stream_id=1 len=61, flags=1, paused=0
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [READ_DATA_START] [DATA] Sniffed content
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [READ_DATA_START] [SESSION] State READ_DATA_START -> READ_DATA
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [READ_DATA] [RECV] [DATA] Received: stream_id=1, flags=1
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [READ_DATA] [RECV] [DATA] window=61/6291456
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [READ_DATA] [SESSION] Closed stream 1: NO_ERROR
Apr 06 12:43:10 gpd geoclue[913952]: [SESSION QUEUE] [0x558942966790] [RUNNING] run_until_read_done
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [READ_DATA] Client stream EOF
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [READ_DATA] [SESSION] State READ_DATA -> READ_DONE
Apr 06 12:43:10 gpd geoclue[913952]: [CLIENT] [C4-S1] [READ_DONE] Finished stream 1: completed
Apr 06 12:43:10 gpd geoclue[913952]: [SESSION QUEUE] [0x558942966790] [RUNNING] Message completed
Apr 06 12:43:10 gpd geoclue[913952]: [SESSION QUEUE] [0x558942966790] [FINISHING] Processing item, paused=0 state=9
Apr 06 12:43:10 gpd geoclue[913952]: Got following response from 'https://api.beacondb.net/v1/geolocate':
                                     {"location":{"lat":28.999849,"lng":-13.489019},"accuracy":50}
Apr 06 12:43:10 gpd geoclue[913952]: New location available from GClueWifi
Apr 06 12:43:10 gpd geoclue[913952]: Adding (99, '', 0, 0, [[0x2c, 0x96, 0x82, 0x96, 0xca, 0x3f], [0x54, 0xec, 0xb0, 0x01, 0x28, 0x51], [0x66, 0x29, 0xed, 0xdc, 0x41, 0x41], [0x70, 0x4f, 0x57, 0xd5, 0xbc, 0xed], [0x78, 0x29, 0xed, 0xdc, 0x41, 0x34], [0x78, 0x29, 0xed, 0xdc, 0x41, 0x41], [0xa6, 0x97, 0x33, 0x0d, 0xdf, 0xfe]]) / WiFi to cache (new size: 4; hit ratio 0.00%)
Apr 06 12:43:14 gpd geoclue[913952]: WiFi AP 'OLITA_PLUS' removed.
Apr 06 12:43:14 gpd geoclue[913952]: WiFi scan done, next scheduled in 10 seconds
```
