From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.litestar: refactor
Date: Wed, 10 Sep 2025 05:51:25 +0000
Message-ID: <440778.c3273412129@nixpkgs.nixlore.dev>
In-Reply-To: <440778@nixpkgs.nixlore.dev>
References: <440778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440778#issuecomment-3273412129
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says bca042ad9c05c6448eb0b8ca80175b0850e5d3eb `python313Packages.litestar: refactor` broke the eval of `litestar.optional-dependencies.valkey` attribute:

```
    $ nix eval --impure --expr 'with import ./. {}; litestar.optional-dependencies.valkey'
    error:
       … while evaluating the attribute 'optional-dependencies.valkey'
         at pkgs/development/python-modules/litestar/default.nix:125:5:
          124|     structlog = [ structlog ];
          125|     valkey = [ valkey ] ++ valkey.optional-dependencies.libvalkey;
             |     ^
          126|     yaml = [ pyyaml ];

       … while evaluating the attribute 'optional-dependencies.libvalkey'
         at pkgs/development/interpreters/python/mk-python-derivation.nix:408:17:
          407|       // optionalAttrs (optional-dependencies != { }) {
          408|         inherit optional-dependencies;
             |                 ^
          409|       }

       error: attribute 'libvalkey' missing
       at pkgs/development/python-modules/litestar/default.nix:125:28:
          124|     structlog = [ structlog ];
          125|     valkey = [ valkey ] ++ valkey.optional-dependencies.libvalkey;
             |                            ^
          126|     yaml = [ pyyaml ];
```
