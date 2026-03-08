From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add missing linkConfig options to type checker
Date: Sun, 08 Mar 2026 10:53:56 +0000
Message-ID: <497731.rc2901676246@nixpkgs.nixlore.dev>
In-Reply-To: <497731.patch.db7de8d88427@nixpkgs.nixlore.dev>
References: <497731@nixpkgs.nixlore.dev> <497731.patch.db7de8d88427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497731#discussion_r2901676246
X-GitHub-Login: flokli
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

At least on my `systemd.link(5)` and the [official systemd one](https://www.freedesktop.org/software/systemd/man/latest/systemd.link.html#) the range still goes to 4096.
