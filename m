From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zigbee2mqtt: allow using mDNS for adapters
Date: Fri, 05 Dec 2025 21:38:32 +0000
Message-ID: <468218.c3618682782@nixpkgs.nixlore.dev>
In-Reply-To: <468218@nixpkgs.nixlore.dev>
References: <468218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468218#issuecomment-3618682782
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, this is the stacktrace I collected from zigbee2mqtt when debugging:
```
        # Starting Zigbee2MQTT without watchdog.
        # Migration notes written in /var/lib/zigbee2mqtt/migration-1-to-2.log
        # Migration notes written in /var/lib/zigbee2mqtt/migration-2-to-3.log
        # Migration notes written in /var/lib/zigbee2mqtt/migration-3-to-4.log
        # [2025-11-24 19:49:42] info:         z2m: Logging to console
        # [2025-11-24 19:49:42] info:         z2m: Starting Zigbee2MQTT version 2.6.3 (commit #unknown)
        # [2025-11-24 19:49:42] info:         z2m: Starting zigbee-herdsman (6.3.2)
        # [2025-11-24 19:49:42] info:         zh:adapter:discovery: Starting mdns discovery for coordinator: slzb-06
        # SystemError: A system error occurred: uv_interface_addresses returned Unknown system error 97 (Unknown system error 97)
        #     at Object.networkInterfaces (node:os:217:16)
        #     at allInterfaces (/nix/store/hka500f7g0nk33n8c9gmbld2ih6h754j-zigbee2mqtt-2.6.3/lib/node_modules/zigbee2mqtt/node_modules/.pnpm/multicast-dns@7.2.5/node_modules/multicast-dns/index.js:184:21)
        #     at EventEmitter.that.update (/nix/store/hka500f7g0nk33n8c9gmbld2ih6h754j-zigbee2mqtt-2.6.3/lib/node_modules/zigbee2mqtt/node_modules/.pnpm/multicast-dns@7.2.5/node_modules/multicast-dns/index.js:134:63)
        #     at Socket.<anonymous> (/nix/store/hka500f7g0nk33n8c9gmbld2ih6h754j-zigbee2mqtt-2.6.3/lib/node_modules/zigbee2mqtt/node_modules/.pnpm/multicast-dns@7.2.5/node_modules/multicast-dns/index.js:55:12)
        #     at Socket.emit (node:events:531:35)
        #     at startListening (node:dgram:209:10)
        #     at node:dgram:404:7
        #     at processTicksAndRejections (node:internal/process/task_queues:91:21)
```
Edit: looked it up, seems indeed getifaddrs: https://github.com/libuv/libuv/blob/d7dda9edfec189f9087d13f970525188db06464d/src/unix/linux.c#L1967
