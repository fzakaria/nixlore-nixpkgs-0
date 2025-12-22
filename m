From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] proton-vpn-cli: init at 0.1.2
Date: Mon, 22 Dec 2025 20:06:44 +0000
Message-ID: <473395.c3683983682@nixpkgs.nixlore.dev>
In-Reply-To: <473395@nixpkgs.nixlore.dev>
References: <473395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473395#issuecomment-3683983682
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test OK locally :heavy_check_mark: 

```shell
./result/bin/protonvpn --verbose connect --country FR
2025-12-22T20:04:33.628182+00:00 | proton.vpn.split_tunneling.interface:52 | WARNING | Split tunneling backend not found
2025-12-22T20:04:33.713106+00:00 | proton.vpn.core.connection:508 | INFO | CONN:STATE_CHANGED | Disconnected (initial state)
2025-12-22T20:04:33.715641+00:00 | proton.vpn.core.connection:400 | INFO | CONN.CONNECT:START | Server: FR#XX / Domain: node-fr-XX.protonvpn.net / IP: XX / OpenVPN Ports: ProtocolPorts(udp=[80, 51820, 4569, 1194, 5060], tcp=[443, 7770, 8443]) / WireGuard Ports: ProtocolPorts(udp=[443, 88, 1224, 51820, 500, 4500], tcp=[443]) / Protocol: wireguard / Backend: None
2025-12-22T20:04:33.716684+00:00 | proton.vpn.core.connection:415 | INFO | Using certificate based authentication for openvpn: True
2025-12-22T20:04:33.785075+00:00 | proton.vpn.core.connection:508 | INFO | CONN:STATE_CHANGED | Connecting
2025-12-22T20:04:33.972595+00:00 | proton.vpn.backend.networkmanager.core.networkmanager:91 | INFO | VPN server REACHABLE.
2025-12-22T20:04:34.370873+00:00 | proton.vpn.backend.networkmanager.core.localagent_mixin:69 | INFO | Waiting for agent status from node-fr-XX.protonvpn.net...
2025-12-22T20:04:34.395553+00:00 | proton.vpn.backend.networkmanager.core.localagent_mixin:128 | INFO | Using default VPN connection features.
2025-12-22T20:04:34.605457+00:00 | proton.vpn.local_agent/transport_stream.rs:80 | INFO | Receiving: Response { status: Some(StatusMessage { state: Connected, reason: None, features: Some(AgentFeatures { netshield_level: Some(0), randomized_nat: Some(true), split_tcp: Some(true), port_forwarding: Some(false), forwarded_port: None, jail: Some(false), bouncing: Some("4") }), connection_details: Some(ConnectionDetails { device_ip: Some("[secret]"), device_country: Some("FR"), server_ipv4: Some("[secret]"), server_ipv6: Some("[secret]") }), features_statistics: None }), error: None }
2025-12-22T20:04:34.605839+00:00 | proton.vpn.backend.networkmanager.core.localagent_mixin:139 | INFO | Agent status received: Status { state: CONNECTED, reason: None, features: Some(AgentFeatures { features: AgentFeatures { netshield_level: Some(0), randomized_nat: Some(true), split_tcp: Some(true), port_forwarding: Some(false), forwarded_port: None, jail: Some(false), bouncing: Some("4") } }), connection_details: Some(ConnectionDetails { device_ip: "[secret]", device_country: Some("FR"), server_ipv4: Some("[secret]"), server_ipv6: Some("[secret]") }) }
2025-12-22T20:04:34.606189+00:00 | proton.vpn.core.connection:508 | INFO | CONN:STATE_CHANGED | Connected
Connected to FR#XX in Paris, France. Your new IP address is [secret].
```

Then `curl https://ifconfig.me/` returns Proton VPN IP address.
