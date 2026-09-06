From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nordvpn: make more secure and robust
Date: Sun, 06 Sep 2026 14:31:03 +0000
Message-ID: <547437.c5559900770@nixpkgs.nixlore.dev>
In-Reply-To: <547437@nixpkgs.nixlore.dev>
References: <547437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547437#issuecomment-5559900770
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built a VM from this PR and verified the sandboxing lands and doesn't break anything:
> 
>     * All the new directives are active on `nordvpnd` (`ProtectSystem=strict`, `RestrictAddressFamilies`, `RestrictNamespaces`, `ProtectControlGroups`, `DeviceAllow=/dev/net/tun`, `NoNewPrivileges`, `ReadWritePaths=/tmp`, `WorkingDirectory=/var/lib/nordvpn`).
> 
>     * Capabilities locked to exactly `CAP_NET_ADMIN` (`CapEff`/`CapBnd`/`CapPrm`/`CapAmb`/`CapInh` all `0x1000`).
> 
>     * `tun` + `wireguard` kernel modules auto-loaded.
> 
>     * `norduserd` starts as a user service via `default.target` (no graphical session needed).
> 
>     * A real `nordvpn connect` establishes a tunnel under the sandbox*(connected through a NordVPN server, got an exit IP) and `disconnect` works. no sandbox violations during the connection.
> 
> 
> Looks good from my side

Is this an approval for merging?
