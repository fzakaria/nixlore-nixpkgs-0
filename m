From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: Add missing network options to type checker
Date: Sun, 06 Dec 2026 16:43:47 +0000
Message-ID: <506245.rc4817740017@nixpkgs.nixlore.dev>
In-Reply-To: <506245.rc4816342302@nixpkgs.nixlore.dev>
References: <506245@nixpkgs.nixlore.dev> <506245.rc4816342302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506245#discussion_r4817740017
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

Yes, I let my LLM test it in a NixOS VM test. I also made the upstream PR here and link to the code that shows it uses the normal timespan parsing code:

* https://github.com/systemd/systemd/pull/45298

There are ton of other systemd documentation (and `networkd` implementation) bugs btw that an LLM will easily find, see e.g. https://github.com/systemd/systemd/pull/45298#issuecomment-7460930014, maybe they are interesting for you / maybe they misled the typechecks of other options.
