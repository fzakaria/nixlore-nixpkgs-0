From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: switch back to llvm_21 for aarch64-darwin
Date: Thu, 11 Dec 2025 15:46:38 +0000
Message-ID: <462094.c3642548062@nixpkgs.nixlore.dev>
In-Reply-To: <462094@nixpkgs.nixlore.dev>
References: <462094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462094#issuecomment-3642548062
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval failure in haskell packages. cc @sternenseemann @maralorn

```
❯ rg tls_2_1_
pkgs/development/haskell-modules/hackage-packages.nix
687782:  tls_2_1_13 = callPackage (

pkgs/development/haskell-modules/configuration-common.nix
3027:      (super.http2-tls.override { tls = self.tls_2_1_12; });
```

Caused by 75bdc641bc387759a1c67a4906e1a5053034228b https://github.com/NixOS/nixpkgs/pull/467550#issuecomment-3642557728
