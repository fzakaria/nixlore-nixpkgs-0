From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `-fobject-determinism` is enabled by default in the generic Haskell package builder
Date: Sat, 16 May 2026 10:17:43 +0000
Message-ID: <517443.c4466561777@nixpkgs.nixlore.dev>
In-Reply-To: <517443@nixpkgs.nixlore.dev>
References: <517443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517443#issuecomment-4466561777
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dislike this argument because I could just as well say the "well, but sure, however you can set `enableObjectDeterminism = true`"?

No. Reproducible builds are practically only interesting if the default binary cache is populated with them. You do not need bit for bit reproducibility if you can trust your local build environment which you are in control of (or at least can reasonably assume). This is not the case for the Nixpkgs build infrastructure which you need to blindly trust *unless* build outputs are reproducible which at least allows verifying whether trust is warranted after the fact.


> Interface files determinism

Build outputs contain interface files, so yes.
