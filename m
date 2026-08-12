From: "andersonjoseph" <andersonjoseph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nordvpn: make more secure and robust
Date: Wed, 12 Aug 2026 15:01:50 +0000
Message-ID: <547437.c5268576572@nixpkgs.nixlore.dev>
In-Reply-To: <547437@nixpkgs.nixlore.dev>
References: <547437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547437#issuecomment-5268576572
X-GitHub-Login: andersonjoseph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built a VM from this PR and verified the sandboxing lands and doesn't break anything:

- All the new directives are active on `nordvpnd` (`ProtectSystem=strict`, `RestrictAddressFamilies`, `RestrictNamespaces`, `ProtectControlGroups`, `DeviceAllow=/dev/net/tun`, `NoNewPrivileges`, `ReadWritePaths=/tmp`, `WorkingDirectory=/var/lib/nordvpn`).
- Capabilities locked to exactly `CAP_NET_ADMIN` (`CapEff`/`CapBnd`/`CapPrm`/`CapAmb`/`CapInh` all `0x1000`).
- `tun` + `wireguard` kernel modules auto-loaded.
- `norduserd` starts as a user service via `default.target` (no graphical session needed).
- A real `nordvpn connect` establishes a tunnel under the sandbox*(connected through a NordVPN server, got an exit IP) and `disconnect` works. no sandbox violations during the connection.

Looks good from my side
