From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-asyncio: 1.4.0 -> 1.4.1
Date: Sun, 01 Nov 2026 09:20:35 +0000
Message-ID: <579033.c6555462922@nixpkgs.nixlore.dev>
In-Reply-To: <579033@nixpkgs.nixlore.dev>
References: <579033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579033#issuecomment-6555462922
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says ead659ff54669e625ae9fb61c9fae9e3b54480d8 `python3Packages.pytest-asyncio: fix passthru.tests` broke the eval in `staging` as:

```
$ nix-instantiate -A pypy310Packages.pytest-asyncio_0.tests
error:
       … while evaluating the attribute 'pytest'
         at pkgs/development/python-modules/pytest-asyncio/0.nix:42:5:
           41|     skipBulkUpdate = true;
           42|     tests.pytest = callPackage ./tests.nix { };
             |     ^
           43|   };

       … while evaluating a branch condition
         at lib/customisation.nix:326:5:
          325|     # if nonempty, check if the function has defaults for those other args
          326|     if unpassedArgs == { } || all (value: value) (attrValues unpassedArgs) then
             |     ^
          327|       makeOverridable f allArgs

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: path 'pkgs/development/python-modules/pytest-asyncio/tests.nix' does not exist
```

The commit is probably wrong as it removes the reference, but the eval failure is still presrent.
