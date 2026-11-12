From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Thu, 12 Nov 2026 22:58:24 +0000
Message-ID: <521260.c6838279743@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-6838279743
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads-up for the `botan-low` conflict in `configuration-common.nix` when merging: master now has botan3 3.14.1 (#583520), and 0ca988fcc6a2 added `botan-low-botan-3.14-tests.patch` inside the version pin that #582945 removed on haskell-updates. Taking the haskell-updates side would drop the patch as well. The pin is redundant here, but the patch is still needed, so the hunk should become:

```nix
  # 2026-11-05: Adapt tests to Botan 3.14, which rejects DSA groups with
  # q > 256 bits and reports PBKDF2 without a PRF as not implemented
  botan-low = appendPatch ./patches/botan-low-botan-3.14-tests.patch super.botan-low;
```

Tested on x86_64-linux with haskell-updates 64f005022a62 plus master's botan3 3.14.1: with this line all 6296 botan-low tests pass; without the patch 30 fail.
