From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add missing linkConfig options to type checker
Date: Sun, 08 Mar 2026 22:59:56 +0000
Message-ID: <497731.rc2902562483@nixpkgs.nixlore.dev>
In-Reply-To: <497731.rc2901676246@nixpkgs.nixlore.dev>
References: <497731@nixpkgs.nixlore.dev> <497731.rc2901676246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497731#discussion_r2902562483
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

The [original PR](https://github.com/systemd/systemd/pull/17635) did not give any justification for the maximum 4096. As far as I can tell, the number seems to originate from the following comment from @poettering on that PR:

> should really have their own parse function, that filters out == 0 and > 4096

I can't find any earlier discussion of what motivated that choice. I'm thinking I'll open a PR to systemd to increase the maximum to `8184` (which would solve my use case), and see what they say.
