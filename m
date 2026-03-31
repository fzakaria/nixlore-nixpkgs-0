From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {forgejo,forgejo-lts,forgejo-runner}: Use stdenvNoCC instead of stdenv
Date: Tue, 31 Mar 2026 16:54:52 +0000
Message-ID: <505358.c4164050498@nixpkgs.nixlore.dev>
In-Reply-To: <505358@nixpkgs.nixlore.dev>
References: <505358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505358#issuecomment-4164050498
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The real question is: how is that `stdenv` being used?

The difference in closure comes-in when calling `stdenvNoCC.mkDerivation` vs. `stdenv.mkDerivation`.

Neither of those derivations use that pattern. They instead rely on `buildGoModule`, which still relies on `stdenv`:

https://github.com/NixOS/nixpkgs/blob/1a672a12980327d64c830107edd5802d1909d134/pkgs/build-support/go/module.nix#L10
https://github.com/NixOS/nixpkgs/blob/1a672a12980327d64c830107edd5802d1909d134/pkgs/build-support/go/module.nix#L83

* * *

Now, how ***is*** `stdenv` used here? Only to rely on `hostPlatform.isLinux` and `isDarwin`. Neither of those attributes introduce inputs to the derivation. They are purely used at evaluation time.

* * *

If there was an argument to make about "purity" of the evaluation, neither `stdenv` nor `stdenvNoCC` would be "the most proper". *While it likely never is the case in practice*, any builder could be referring to any arbitrary `stdenv` that differs from the `callPackage`-provided one.

It should be coming from `buildGoModule`, but since that's not a thing that is available on it directly, it would technically be feasible to reply on the `finalAttrs` to get the derivation's own final `stdenv`...

But that's quite a cumbersome way to refer to a `stdenv`.

> But, doesn't that infrec???? No! Self-referrential values are fine within Nix due to laziness\*. As long as the value being referred to doesn't depend on a value that refers to the value being set.
>
> \* No clue about performance impacts if any.
