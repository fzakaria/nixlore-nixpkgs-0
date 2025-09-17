From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canokey-qemu: mark broken
Date: Wed, 17 Sep 2025 18:37:12 +0000
Message-ID: <443806.c3304145179@nixpkgs.nixlore.dev>
In-Reply-To: <443806@nixpkgs.nixlore.dev>
References: <443806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443806#issuecomment-3304145179
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it would be good. Unfortunately, CanoKey is the only virtual CTAP library QEMU supports; it supports a [software‐emulated U2F device](https://www.qemu.org/docs/master/system/devices/usb-u2f.html#u2f-emulated), but I don’t think that would work with the FIDO2 `hmac-secret` stuff (and the library seems even more unmaintained).

We could perhaps have a manually‐run test that passes through a host FIDO2 device – that wouldn’t work on Hydra, but it’s not a channel blocker to begin with, so manually running these tests is the only way they prevent issues from reaching the channels anyway. It would also be a more end‐to‐end test, which is nice, albeit less convenient to run.

Ideally, we could get `canokey-qemu` on an up‐to‐date `canokey-core` and `canokey-core` on an up‐to‐date Mbed TLS, since relying on a library seemingly abandoned by its upstream to keep this tested doesn’t seem ideal, especially if systemd starts exposing newer FIDO2 functionality in future. My sense is that the test is relatively unlikely to catch issues specific to our NixOS integration, which is [quite minimal](https://github.com/NixOS/nixpkgs/blob/520f41d0dea83c22aba36314a2cfe663e8d344b2/nixos/modules/system/boot/systemd/fido2.nix), though. It would be useful if systemd cuts a release with totally broken FIDO2 support. I don’t think that’s happened and I’d *hope* it’d be caught in the release candidate phase, but I admittedly don’t know how thorough their QA is.
