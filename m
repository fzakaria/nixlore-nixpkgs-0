From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix minimal build
Date: Thu, 30 Jul 2026 15:50:19 +0000
Message-ID: <547200.c5133133726@nixpkgs.nixlore.dev>
In-Reply-To: <547200@nixpkgs.nixlore.dev>
References: <547200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547200#issuecomment-5133133726
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Surely this should at most be a checkInput? But I also fear that if I accept this change without a fix being sent upstream to QEMU, our "minimal" QEMU will forever be stuck with this non-minimal dependency.

`checkInputs` arent included in `buildInputs` when `doCheck` is true, which it is in qemu, so since the tests are failing to build rather than run and they get built even when `doCheck` is false so that wouldn't fix it.

also adding it to the minimal build is functionally free since it's already included in the closure because of gnutls:
```
❯ nix why-depends -f . gnutls.out libtasn1.out
/nix/store/xx6z7gp9nj379z3p28rpwcjniqln74ps-gnutls-3.8.13
└───/nix/store/8xbpn4hy0d9lzc8d7rxhlz3fnak56sb5-libtasn1-4.21.0
```
adding it to the buildInputs just makes it discoverable during compile time (sorry i realise i should have included that context in the pr)

fair point that it should be fixed upstream, i just tried to create an account with gitlab to submit a bug report but my account was immediately blocked for some reason so i'm waiting on resolving that via support, but when that's done i can submit the report so it gets fixed upstream 👍
