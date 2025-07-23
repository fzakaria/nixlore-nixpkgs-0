From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1: 0.6.0 -> 0.7.1
Date: Wed, 23 Jul 2025 15:33:37 +0000
Message-ID: <427320.c3109145721@nixpkgs.nixlore.dev>
In-Reply-To: <427320@nixpkgs.nixlore.dev>
References: <427320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427320#issuecomment-3109145721
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some research...

*   `blockstream-electrs` is [already broken](https://hydra.nixos.org/build/303179943) on `nixos-unstable` (however, for about a week only)

*   `electrum-cash{,.dist}` fails because `libsecp256k1.so.5` became `libsecp256k1.so.6`.

    This already happened before:

    *   [fix for our `electron-cash`](https://github.com/NixOS/nixpkgs/commit/cf28b966f3590bfcea7edd80e08d4bffeae215fd)
    *   [upstream issue](https://github.com/Electron-Cash/Electron-Cash/issues/3009)

    We probably have to do something similar again, but I don't know anything about `electrum-cash` and can't judge what might break.

    Notifying maintainers @nyanloutre @oxalica

*   `ocamlPackages.secp256k1` builds on `nixos-unstable`, but fails with the pull request at hand, with the error message

    ```
    secp256k1_wrap.c:80:21: error: implicit declaration of function 'secp256k1_ec_privkey_tweak_mul'; did you mean 'secp256k1_ec_pubkey_tweak_mul'? [-Wimplicit-function-declaration]
    ```

    I have no idea what to do here.

    Notifying maintainer @vyorkin
