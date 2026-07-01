From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] dovecot: add mysql-config dependency
Date: Wed, 01 Jul 2026 03:57:30 +0000
Message-ID: <537202.c4850115187@nixpkgs.nixlore.dev>
In-Reply-To: <537202@nixpkgs.nixlore.dev>
References: <537202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537202#issuecomment-4850115187
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes a regression introduced to NixOS 26.05 and fixes a bug preventing `dovecot_2_3` building with `MySQL` support. It is suitable for backporting.

I have built it successfully on `x86_64-linux`.

``` nix
nix-repl> rev
"d08d491e5f4ab10b9ac8f2f087fa2ef2e8503896"
nix-repl> pkgs = legacyPackages.x86_64-linux
nix-repl> :b pkgs.dovecot_2_3.override{withMySQL=true;}
This derivation produced the following outputs:
  out -> /nix/store/wzr37iq6y9lcyws9xrvg1i6h62a0160w-dovecot-2.3.21.1
```
