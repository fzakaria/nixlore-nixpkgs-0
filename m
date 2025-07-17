From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Thu, 17 Jul 2025 21:55:58 +0000
Message-ID: <426211.c3085643429@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3085643429
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT, if `env` was something that can get coerced to a string, such as an integer, a string, a derivation, a list of things that can get coerced into strings, and probably more, it would set the environment variable `env` to whatever the result of that string coercion was. If it could not get coerced to a string (such as a function, list containing an attrset, and probably more), it would fail with an error such as this (full trace)
```nix
❯ nix-build -E "(import ./. {}).callPackage ./test.nix {}" --show-trace
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'test-0.0.0'
         whose name attribute is located at /home/langsjo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'env' of derivation 'test-0.0.0'
         at /home/langsjo/git/nixpkgs/test.nix:28:3:
           27|
           28|   env = lib.map;
             |   ^
           29|

       error: cannot coerce the built-in function 'map' to a string: «primop map»

```
