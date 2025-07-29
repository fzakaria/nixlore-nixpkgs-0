From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1: 0.6.0 -> 0.7.1
Date: Tue, 29 Jul 2025 15:00:01 +0000
Message-ID: <427320.r3067996321@nixpkgs.nixlore.dev>
In-Reply-To: <427320@nixpkgs.nixlore.dev>
References: <427320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427320#pullrequestreview-3067996321
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ocamlPackages.secp256k1 builds on nixos-unstable, but fails with the pull request at hand, with the error message
> secp256k1_wrap.c:80:21: error: implicit declaration of function 'secp256k1_ec_privkey_tweak_mul'; did you mean 'secp256k1_ec_pubkey_tweak_mul'? [-Wimplicit-function-declaration]

This error shows up because libsecp256k1 deprecated `secp256k1_ec_privkey_tweak_mul` a few years ago and removed it in version 0.7.0. As mentioned in the release notes:

> Removed previously deprecated function aliases secp256k1_ec_privkey_negate, secp256k1_ec_privkey_tweak_add and secp256k1_ec_privkey_tweak_mul. Use secp256k1_ec_seckey_negate, secp256k1_ec_seckey_tweak_add and secp256k1_ec_seckey_tweak_mul instead.

The new functions have exactly the same interface, so it should be relatively easy to change.
