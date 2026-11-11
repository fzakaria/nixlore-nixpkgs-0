From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ca: set {NIX_,}SSL_CERT_FILE
Date: Wed, 11 Nov 2026 15:06:18 +0000
Message-ID: <578494.c6799394669@nixpkgs.nixlore.dev>
In-Reply-To: <578494@nixpkgs.nixlore.dev>
References: <578494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578494#issuecomment-6799394669
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think yes, we probable should define some kid of standard

Maybe we should have a soft-rule that derivations should avoid depending on the `cacert` derivation, and instead look in `${SSL_CERT_PATH:-/etc/ssl/certs/ca-certificates.crt}`; we already have a hook to set that variable when `cacert` is in `nativeCheckInputs` for running tests.
Information about web certificates is a good example of "we are interacting with the outside world, we really shouldn't be 'pure' here".

> I had to research for the reason the `NIX_` version was introduced in the first place.

Can you link that discussion? I'm unfamiliar.
