From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arti: 2.2.0 -> 2.3.0
Date: Wed, 13 May 2026 17:51:51 +0000
Message-ID: <518456.c4443824779@nixpkgs.nixlore.dev>
In-Reply-To: <518456@nixpkgs.nixlore.dev>
References: <518456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518456#issuecomment-4443824779
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on aarch64-linux i get
> 
> ```
> error: cannot build '/nix/store/npf36si129yrdcd2mlr169y079ykfmyq-tor-da-keys-da1.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
> ```

Huh, that's right, I can reproduce the same thing with `nom-build -A nixosTests.tor --option allow-import-from-derivation false`. That went unnoticed before, but is an issue with the NixOS test, not arti itself (and probably came up here because I fixed its position in `.passthru.tests.tor` instead of `.passthru.tor`). It's due to this `readFile` call here: https://github.com/NixOS/nixpkgs/blob/e1eeda273ab4f15ae128877201f1b6b66305d6d8/nixos/tests/tor.nix#L91

This was added in #498207 when the test was written. @jpds (as the author of this test), do you have any thoughts on a nicer way to fix this? Maybe we can hardcode/pre-generate key values, or something like that?

I'll try to prepare a PR for the test to pre-generate keys.

EDIT: PR is up at #519900.
