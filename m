From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell{,Packages}: use recurseIntoAttrs
Date: Thu, 04 Sep 2025 21:14:56 +0000
Message-ID: <437195.c3255712133@nixpkgs.nixlore.dev>
In-Reply-To: <437195@nixpkgs.nixlore.dev>
References: <437195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437195#issuecomment-3255712133
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says it somehow introduced an unevaluatable attribute. `haskell.packages.native-bignum.recurseForDerivations` used not to exist, but now it's an untraversable attribute:

```
$ nix-instantiate -A haskell.packages.native-bignum.recurseForDerivations --show-trace
error:
       … from call site
         at lib/attrsets.nix:1229:61:
         1228|   */
         1229|   genAttrs = names: f: genAttrs' names (n: nameValuePair n (f n));
             |                                                             ^
         1230|

       … while calling anonymous lambda
         at pkgs/top-level/haskell-packages.nix:686:11:
          685|         pkgs.lib.genAttrs nativeBignumGhcNames (
          686|           name:
             |           ^
          687|           packages.${name}.override {

       error: attribute 'recurseForDerivations' missing
       at pkgs/top-level/haskell-packages.nix:687:11:
          686|           name:
          687|           packages.${name}.override {
             |           ^
          688|             ghc = bh.compiler.native-bignum.${name};
```
