From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Sat, 28 Nov 2026 06:56:37 +0000
Message-ID: <589625.rc4725923262@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4629213557@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4629213557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4725923262
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/services-udev-rules.nix b/nixos/tests/services-udev-rules.nix
> @@ -0,0 +1,31 @@
> +{ lib, ... }:

Sure, but that test should be done for the module that implements linking things in `pathsToLink`.

This test is redundant except if we do complete black box testing, which to me seems unnecessary in a world where release speed is heavily constrained by the number of tests we can run.

This launches a full VM! The test will take a good 5 minutes, if we put this everywhere that `pathsToLink` is used it'll add up to hours quickly.
