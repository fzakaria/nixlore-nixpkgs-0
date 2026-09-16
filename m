From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: switch to gnutls
Date: Wed, 16 Sep 2026 14:44:39 +0000
Message-ID: <563817.c5699384270@nixpkgs.nixlore.dev>
In-Reply-To: <563817@nixpkgs.nixlore.dev>
References: <563817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563817#issuecomment-5699384270
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://media.ccc.de/v/2026-728-the-gpg-fail-aftermath-on-responsible-disclosure-gpg-and-the-state-of-security-in-2026
https://media.ccc.de/v/39c3-to-sign-or-not-to-sign-practical-vulnerabilities-i
https://gpg.fail/

The tl;dr is: gnupg upstream doesn't have their act together and it is a giant disaster. [The homepage](https://gnupg.org/related_software/libgcrypt/) for libgcrypt has this to say:

> Libgcrypt is a general purpose cryptographic library originally based on code from GnuPG

A LOT of projects (including systemd, microhttpd, libvirt, xmlsec, networkmanager, tpm2-tss) either already migrated away from `libgcrypt`, or are currently doing so. Seeing `libsecret` only uses `libgcrypt` for `service_decode_aes_secret`, and has alternative support to use `gnutls` instead (which is already part of the closure anyways), that seems the much more preferable option to me. Of course this is less clear cut than all the places where `libgcrypt` already was fully deprecated and removed by upstreams, but i still believe there is value in migrating away wherever it doesn't cost us anything. I'd argue the contrary is true: Keeping `libgcrypt` around unnecessarily opens extra attack surface we can avoid by just using the libraries we need to have in the closure anyways.
