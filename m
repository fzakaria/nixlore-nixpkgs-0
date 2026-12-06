From: "Plopmenz" <Plopmenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: Add missing network options to type checker
Date: Sun, 06 Dec 2026 14:08:31 +0000
Message-ID: <506245.rc4817119629@nixpkgs.nixlore.dev>
In-Reply-To: <506245.rc4816342302@nixpkgs.nixlore.dev>
References: <506245@nixpkgs.nixlore.dev> <506245.rc4816342302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506245#discussion_r4817119629
X-GitHub-Login: Plopmenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1454,6 +1459,7 @@ let
>          (assertValueOneOf "FastOpenNoCookie" boolValues)
>          (assertByteFormat "MTUBytes")
>          (assertByteFormat "TCPAdvertisedMaximumSegmentSize")
> +        (assertInt "TCPRetransmissionTimeoutSec")

The config man for this option (https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html#TCPRetransmissionTimeoutSec=) says "Takes time values in seconds", hence why I put this check as such.

Other options usually say "Takes a timespan", so I assumed there was a distinction.

I haven't tested what it actually accepts however. So if you have and it does accept a timespan, please let me know, then I'll also confirm on my side and open a PR to correct it. (And maybe submit a PR to systemd to fix this inconsistency in description)
