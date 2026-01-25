From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: remove by-name overrides (part 2)
Date: Sun, 25 Jan 2026 19:26:58 +0000
Message-ID: <483689.c3797126773@nixpkgs.nixlore.dev>
In-Reply-To: <483689@nixpkgs.nixlore.dev>
References: <483689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483689#issuecomment-3797126773
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the error is actually pretty decent:
```console
> nix-build -I nixpkgs=. --expr 'with (import <nixpkgs> {}); sile.override { lua = lua5_4; }'
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at «string»:1:29:
            1| with (import <nixpkgs> {}); sile.override { lua = lua5_4; }
             |                             ^

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/m/nixpkgs/lib/customisation.nix:194:20:
          193|           */
          194|           newArgs: makeOverridable f (overrideWith newArgs)
             |                    ^
          195|         );

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called with unexpected argument 'lua'
       at /home/m/nixpkgs/pkgs/by-name/si/sile/package.nix:1:1:
            1| {
             | ^
            2|   lib,
       Did you mean lib?
```
