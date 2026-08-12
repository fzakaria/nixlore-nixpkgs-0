From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libp11: set p11-kit proxy as default PKCS#11 module
Date: Wed, 12 Aug 2026 21:10:24 +0000
Message-ID: <550646.c5272835033@nixpkgs.nixlore.dev>
In-Reply-To: <550646@nixpkgs.nixlore.dev>
References: <550646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550646#issuecomment-5272835033
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse this one has been sitting on `9.needs: reviewer` — `libp11` has no maintainers, and you merged the last non-bot change to it (#365084), so apologies for the direct ping.

It sets the p11-kit proxy as libp11's default PKCS#11 module, which is upstream's own default; we currently get no default at all because p11-kit isn't present at configure time. There's a `passthru.tests` entry covering it.

It's the base of a small series making smartcard/TPM EAP-TLS work out of the box:
this → #550647 (register the tpm2 module with p11-kit) → #550650 (a `pkcs11` option in `networking.wireless`).
