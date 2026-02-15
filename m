From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litestar: update dependencies
Date: Sun, 15 Feb 2026 07:29:36 +0000
Message-ID: <489152.c3903545921@nixpkgs.nixlore.dev>
In-Reply-To: <489152@nixpkgs.nixlore.dev>
References: <489152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489152#issuecomment-3903545921
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that 941353f8518655b834e9b678a99b4cd9541088d4 broke the eval of  `litestar.optional-dependencies` in` staging-next` as:

```
$ nix-instantiate -A litestar.optional-dependencies
error:
       … while evaluating the attribute 'valkey'
         at pkgs/development/python-modules/litestar/default.nix:126:5:
          125|     structlog = [ structlog ];
          126|     valkey = [ valkey ] ++ valkey.optional-dependencies.libvalkey;
             |     ^
          127|   };

       … while evaluating the attribute 'optional-dependencies.libvalkey'
         at pkgs/development/interpreters/python/mk-python-derivation.nix:420:11:
          419|           dependencies
          420|           optional-dependencies
             |           ^
          421|           ;

       error: attribute 'libvalkey' missing
       at pkgs/development/python-modules/litestar/default.nix:126:28:
          125|     structlog = [ structlog ];
          126|     valkey = [ valkey ] ++ valkey.optional-dependencies.libvalkey;
             |                            ^
          127|   };
```
