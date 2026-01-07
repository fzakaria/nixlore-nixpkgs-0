From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_5: init at 5.5.0
Date: Wed, 07 Jan 2026 21:10:23 +0000
Message-ID: <473564.c3720829931@nixpkgs.nixlore.dev>
In-Reply-To: <473564@nixpkgs.nixlore.dev>
References: <473564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473564#issuecomment-3720829931
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be reasonable to extend `golden_LUA_PATHS` with `5.5` support? Otherwise `lua5_5.tests` fails the eval in `staging` as:

```
$ nix build --no-link -f. lua5_5.tests
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'test-lua-5.5.0-check-default-lua-path'
         whose name attribute is located at pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'test-lua-5.5.0-check-default-lua-path'
         at pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       error: attribute '"5.5"' missing
       at pkgs/development/interpreters/lua-5/tests/default.nix:65:25:
           64|     let
           65|       golden_LUA_PATH = golden_LUA_PATHS.${lib.versions.majorMinor lua.version};
             |                         ^
           66|     in
       Did you mean one of 5.1, 5.2, 5.3, 5.4 or 2.0?
```
