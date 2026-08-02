From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Sun, 02 Aug 2026 19:04:17 +0000
Message-ID: <543303.rc3700057052@nixpkgs.nixlore.dev>
In-Reply-To: <543303.rc3673214861@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.rc3673214861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3700057052
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bpfilter.nix b/nixos/modules/services/networking/bpfilter.nix
> @@ -0,0 +1,472 @@
> +{

The NixOS manual has a [chapter about NixOS tests](https://nixos.org/manual/nixos/stable/#sec-nixos-tests) which is good IMO.

Further, reading into [existing NixOS tests here](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests) helped me a lot, esp. to see examples on how to tackle specific problems or so. E.g. [`nat.nix`](https://github.com/NixOS/nixpkgs/blob/1dbd47a2839a12d278009b7931dde2cfb32e9118/nixos/tests/nat.nix) shows how to setup a test environment with 3 VMs (server <> NAT router <> client).

Shamelessly referencing my own bad code
Otherwise feel free to look e.g. into [my server repo](https://github.com/Zocker1999NET/server/blob/0cb08464836d7d22eb249dd66e61fccb1bd1a7f3/nix/checks/nixosTests/legacy.nix#L87) which contains very complex tests which combine multiple NixOS VMs to verify network connectivity 😁. My tests are probably not the best to learn in general how to NixOS tests work, but they show how a very complex network scenarios can also be tested with a NixOS test using `virtualization.vlans`.
- [`router`](https://github.com/Zocker1999NET/server/blob/0cb08464836d7d22eb249dd66e61fccb1bd1a7f3/nix/checks/nixosTests/legacy.nix#L87) emulates an ISP, a "public" server & an client to verify that a router forwards & blocks connections as expected
- [`router-tailscale`](https://github.com/Zocker1999NET/server/blob/0cb08464836d7d22eb249dd66e61fccb1bd1a7f3/nix/checks/nixosTests/legacy.nix#L529) is similar but smaller, as it primarily verifies that integrating a VPN service does work as intended
