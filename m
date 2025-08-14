From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Thu, 14 Aug 2025 17:57:07 +0000
Message-ID: <432957.c3189388921@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#issuecomment-3189388921
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would take a look. But it is first time reviewing the core of the Nix builtin function,

Thank you for helping out! To be precise, `buildEnv` is provided by Nixpkgs instead of Nix.

> are there any ways that I can test with this change? Would building derivations with the change be helpful?

Maybe we could build some packages given `buildEnv`'s wide adoption, or build some custom packages constructed by `buildEnv`.

For example,

```
nix build --no-link --print-out-paths -L --impure --expr "
  let
    pkgs = import ./. { };
  in
  pkgs.buildEnv (finalAttrs: {
    paths = with pkgs; [ hello figlet ];
  })
"
```

and compare its output contents with that of `hello` and `figlet`.

I have little idea how to test it thoroughly, either. I tried to write some test cases when working on `ignoreSingleFileOutputs`, but it turned out to be harder than I had thought.
