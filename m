From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 20 Mar 2026 07:11:42 +0000
Message-ID: <478109.c4096166572@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-4096166572
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 23f1e6370d1edf6b3b44bbe5f244b878c02c64b1 broke eval of at least `snipe-it.tests` as:

```
$ nix-instantiate -A snipe-it.tests
error:
       … while evaluating the attribute 'drvPath'
         at lib/customisation.nix:445:7:
          444|     // {
          445|       drvPath =
             |       ^
          446|         assert condition;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating the option `testScriptString':

       … while evaluating definitions from `nixos/lib/testing/testScript.nix':

       … while evaluating definitions from `nixos/tests/web-apps/snipe-it.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'testScript' called with unexpected argument 'containers'
       at nixos/tests/web-apps/snipe-it.nix:47:5:
           46|   testScript =
           47|     { nodes }:
             |     ^
           48|     let
```
