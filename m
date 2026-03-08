From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add missing linkConfig options to type checker
Date: Sun, 08 Mar 2026 18:15:09 +0000
Message-ID: <497731.rc2902217057@nixpkgs.nixlore.dev>
In-Reply-To: <497731.rc2901676246@nixpkgs.nixlore.dev>
References: <497731@nixpkgs.nixlore.dev> <497731.rc2901676246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497731#discussion_r2902217057
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -155,8 +199,8 @@ let
>          (assertRange "CombinedChannels" 1 4294967295)
>          (assertInt "RxBufferSize")
>          (assertInt "TxBufferSize")
> -        (assertRange "ReceiveQueues" 1 4096)
> -        (assertRange "TransmitQueues" 1 4096)
> +        (assertRange "ReceiveQueues" 1 8184)

For my NIC `ethtool -g eth0` outputs
```
Ring parameters for eth0:
RX:	8184
RX Mini:	n/a
RX Jumbo: n/a
TX: 8184
TX push buff len: n/a
HDS thresh: n/a
RX: 2048
RX Mini: n/a
RX Jumbo: n/a
TX: 4096
RX Buf Len: n/a
CQE Size: n/a
TX Push: off
RX Push: off
TX push buff len:	n/a
TCP data split: n/a
HDS thresh: n/a
```
I can then run `ethtool --set-ring eth0 rx 8184 tx 8184` and RX and TX are updated appropriately (and I can measure a speed difference with `iperf3`).

Do you know if there is any reason why `systemd.link(5)` only supports buffer sizes up to 4096? Should this be reported upstream as a bug in their documentation?
