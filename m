From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Tracking:_End=E2=80=90to=E2=80=90end_NixOS_boot_security?=
Date: Wed, 14 Oct 2026 23:26:29 +0000
Message-ID: <549372.c6180729691@nixpkgs.nixlore.dev>
In-Reply-To: <549372@nixpkgs.nixlore.dev>
References: <549372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549372#issuecomment-6180729691
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ndgigliotti, support for signing `systemd-boot` has already landed in https://github.com/NixOS/nixpkgs/pull/549373, and we already have a UKI builder in NixOS as `system.build.uki`. The `ukify` part of those commits looks like it mostly duplicates that existing functionality within the bootloader script; even when signing a UKI outside of Nix, it’s not necessary to move the build outside. We may use UKIs for the signed kernel images; it would have a lot of advantages like `.dtbauto` support, though there are trade‐offs to consider.

However, the approach of signing in the bootloader script, as done by Lanzaboote and those commits, won’t work for upstream support: the signing inherently happens outside of a Nix derivation build, and therefore it cannot compose with further builds that consume the signed kernel image. That doesn’t work when we need to be able to build signed kernel images on central build infrastructure, build ISOs within Nix that take signed kernel images and bootloaders as inputs, copy NixOS system closures with pre‐signed kernels to remote machines without signing keys, etc., which is why we’re designing around the autopen approach.

I think it doesn’t make sense to upstream these changes to Nixpkgs, as the approach we’re working on will support those seamlessly while still enabling all the same use cases that work with local activation‐time signing. Lanzaboote already does a good job of supporting that out‐of‐tree today, and I think there’s no fundamental obstacle to its signing tooling working with the systemd stub.
