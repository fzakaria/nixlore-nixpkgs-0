From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.tcod-haskell: fix eval with allowBroken
Date: Wed, 08 Oct 2025 03:37:49 +0000
Message-ID: <449764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449764
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libtcod` was removed in https://github.com/NixOS/nixpkgs/pull/448603 which is causing nixpkgs-review to fail.  Similar to https://github.com/NixOS/nixpkgs/issues/439496.
```
error:
       … while querying the derivation named 'tcod-haskell-0.3.0.0'

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'tcod-haskell-0.3.0.0'
         whose name attribute is located at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildInputs' of derivation 'tcod-haskell-0.3.0.0'
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:596:13:
          595|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          596|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          597|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … while calling the 'elemAt' builtin
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:596:27:
          595|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          596|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |                           ^
          597|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … while calling the 'map' builtin
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:506:14:
          505|             (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          506|             (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
             |              ^
          507|           ]

       … from call site
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:506:65:
          505|             (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          506|             (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
             |                                                                 ^
          507|           ]

       … while calling 'checkDependencyList''
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:451:26:
          450|       checkDependencyList' =
          451|         positions: name: deps:
             |                          ^
          452|         imap1 (

       … from call site
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:452:9:
          451|         positions: name: deps:
          452|         imap1 (
             |         ^
          453|           index: dep:

       … while calling 'imap1'
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/lib/lists.nix:345:14:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |              ^
          346|

       … while calling the 'genList' builtin
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/lib/lists.nix:345:20:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                    ^
          346|

       … while evaluating the second argument passed to builtins.genList

       … while calling the 'length' builtin
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/lib/lists.nix:345:60:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                                            ^
          346|

       … from call site
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:420:7:
          419|     if __propagatePkgConfigDepends then
          420|       propagatePlainBuildInputs allPkgconfigDepends'
             |       ^
          421|     else

       … while calling 'propagatePlainBuildInputs'
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:394:9:
          393|       propagatePlainBuildInputs =
          394|         drvs:
             |         ^
          395|         map (i: i.val) (

       … while calling the 'map' builtin
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:395:9:
          394|         drvs:
          395|         map (i: i.val) (
             |         ^
          396|           builtins.genericClosure {

       … while calling the 'genericClosure' builtin
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:396:11:
          395|         map (i: i.val) (
          396|           builtins.genericClosure {
             |           ^
          397|             startSet = map (drv: {

       … while calling the 'map' builtin
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:397:24:
          396|           builtins.genericClosure {
          397|             startSet = map (drv: {
             |                        ^
          398|               key = drv.outPath;

       … while calling the 'filter' builtin
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:400:17:
          399|               val = drv;
          400|             }) (builtins.filter propagateValue drvs);
             |                 ^
          401|             operator =

       … while calling 'propagateValue'
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:388:9:
          387|       propagateValue =
          388|         drv: lib.isDerivation drv && (__onlyPropagateKnownPkgConfigModules -> drv ? meta.pkgConfigModules);
             |         ^
          389|

       … in the left operand of the AND (&&) operator
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:388:35:
          387|       propagateValue =
          388|         drv: lib.isDerivation drv && (__onlyPropagateKnownPkgConfigModules -> drv ? meta.pkgConfigModules);
             |                                   ^
          389|

       … from call site
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:388:14:
          387|       propagateValue =
          388|         drv: lib.isDerivation drv && (__onlyPropagateKnownPkgConfigModules -> drv ? meta.pkgConfigModules);
             |              ^
          389|

       … while calling 'isDerivation'
         at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/lib/attrsets.nix:1418:18:
         1417|   */
         1418|   isDerivation = value: value.type or null == "derivation";
             |                  ^
         1419|

       error: attribute 'libtcod' missing
       at /home/zowoq/.cache/nixpkgs-review/pr-449762/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:659635:22:
        659634|     }
        659635|   ) { inherit (pkgs) libtcod; };
             |                      ^
        659636|
       Did you mean one of libccd, libgpod or libtool?
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/449764
base-commit: d53a6ed94274de76c73f5883866394b085845e2f
