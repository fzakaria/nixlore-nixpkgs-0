From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: Add missing network options to type checker
Date: Sun, 06 Dec 2026 12:54:06 +0000
Message-ID: <506245.rc4816838349@nixpkgs.nixlore.dev>
In-Reply-To: <506245.rc4816342302@nixpkgs.nixlore.dev>
References: <506245@nixpkgs.nixlore.dev> <506245.rc4816342302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506245#discussion_r4816838349
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1454,6 +1459,7 @@ let
>          (assertValueOneOf "FastOpenNoCookie" boolValues)
>          (assertByteFormat "MTUBytes")
>          (assertByteFormat "TCPAdvertisedMaximumSegmentSize")
> +        (assertInt "TCPRetransmissionTimeoutSec")

Also:

* `systemd-networkd`'s implementation of this is bugged too, it has no effect:
  * https://github.com/systemd/systemd/issues/45297
* `ip route -json`'s output is bugged too, it doesn't output the `lock` status needed for the kernel to not ignore this:
  * https://lore.kernel.org/netdev/e51759a6-0ce3-42f4-a7ce-cef961cb83bd@nh2.me/T/#u

So @Plopmenz if you used this in your config, you may want to look at the systemd issue.

(All of this was pointed out by my LLM as a "by the way" when working on an unrelated issue, just pointing it out here to save people some time.)
