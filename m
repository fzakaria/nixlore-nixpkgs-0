From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: fix access rights keystore
Date: Tue, 24 Feb 2026 20:33:04 +0000
Message-ID: <493760.c3954566491@nixpkgs.nixlore.dev>
In-Reply-To: <493760@nixpkgs.nixlore.dev>
References: <493760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493760#issuecomment-3954566491
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does have tmpfiles rules:
https://github.com/tpm2-software/tpm2-tss/blob/8d583347863158d1712666ff9582e1409ee53de3/dist/tmpfiles.d/tpm2-tss-fapi.conf.in

`tss/tss/2775` seems to be the permissions upstream uses, `tss/root/2770` proposed here is still more restrictive. We may want to reuse the upstream tmpfiles rules instead, though i guess that is some more work than just doing what is done here, because our paths are more adjustable than upstream expects. I know too little about tpm to properly judge this, but considering an upstream dev is proposing to adjust our setup to be slightly more upstream-aligned this is probably fine.
