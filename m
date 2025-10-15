From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.10 -> LTS 24.12
Date: Wed, 15 Oct 2025 09:23:55 +0000
Message-ID: <445213.c3405434662@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213#issuecomment-3405434662
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have multiple versions of ghc-exactprint in the dependency closure, though it is a mystery why it consistently works on our machines, but seemingly consistently doesn't on the Hydra builders.

```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package haskell-language-server (haskell-language-server-2.11.0.0) requires ghc-exactprint-1.7.1.0-6x0Lt0OUX1n4DylHihsRdz
      package haskell-language-server (haskell-language-server-2.11.0.0) requires ghc-exactprint-1.7.1.0-6x0Lt0OUX1n4DylHihsRdz
      package haskell-language-server (haskell-language-server-2.11.0.0) requires ghc-exactprint-1.7.1.0-6x0Lt0OUX1n4DylHihsRdz
      package apply-refact (apply-refact-0.15.0.0-BLnycfa0wUu2RI1jkHhjpb) requires ghc-exactprint-1.7.1.0-6x0Lt0OUX1n4DylHihsRdz
      package retrie (retrie-1.2.3-EQ0AT5mQjO4ASN8zJrxz5Z) requires ghc-exactprint-1.7.1.0-kVpEFy1LJ04yZ61cXBTsb
```
