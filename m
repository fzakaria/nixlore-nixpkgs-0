From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergerfs: 2.41.1 -> 2.42.0
Date: Thu, 14 May 2026 07:28:06 +0000
Message-ID: <514409.c4448621902@nixpkgs.nixlore.dev>
In-Reply-To: <514409@nixpkgs.nixlore.dev>
References: <514409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514409#issuecomment-4448621902
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @makefu,

> it seems like the official source has overwritten the package (new hash)

Indeed:
``` nix
:l <nixpkgs>

src = fetchFromGitHub { owner = "trapexit"; repo = "mergerfs"; rev = "2.42.0"; sha256 = "sha256-yDICW/iEExvUuuPV6EAd7KRcsHntkrsv9042NnZP/MU="; }
# error: hash mismatch in fixed-output derivation '/nix/store/r3lxz2cxsd67k348nbsz05r85kkgxknc-source.drv':
#          specified: sha256-yDICW/iEExvUuuPV6EAd7KRcsHntkrsv9042NnZP/MU=
#             got:    sha256-FTkJpZkrU9ALMnmeqh1w9r46x4Waq30lA8yAHg3Y54s=
```
I expect the `FTkJ...` one to be okay, but will check with @trapexit.
