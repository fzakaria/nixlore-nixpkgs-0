From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.getExe' in the Python module tree fails due to infinite recursion (involving isDerivation)
Date: Fri, 26 Jun 2026 12:58:59 +0000
Message-ID: <535642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535642
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Context
While moving esphome to `pkgs/development/python-modules` for #535285, I curiously found that the seemingly harmless line `argcomplete = lib.getExe' argcomplete "register-python-argcomplete"` suddenly caused an infinite recursion error.

### Reproduction steps
(using argcomplete as an example, probably applies to other packages as well)
1. Reference argcomplete using lib.getExe' *outside* the Python module tree (e.g. in a by-name derivation), using something like `python3Packages.argcomplete`, and observe it works correctly
2. Reference argcomplete using lib.getExe' *inside* the Python module tree directly, and observe an infinite recursion error

### Logs
```
$ nix-build --show-trace -A python314Packages.esphome
error:
       … while evaluating the attribute 'drvPath'
         at .../nixpkgs/lib/customisation.nix:415:11:
          414|         // {
          415|           drvPath =
             |           ^
          416|             assert condition;

       … while evaluating the attribute 'drvPath'
         at .../nixpkgs/lib/customisation.nix:415:11:
          414|         // {
          415|           drvPath =
             |           ^
          416|             assert condition;

       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'python3.14-esphome-2026.6.2'
         whose name attribute is located at .../nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11
         at .../nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11:
          650|         derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
          651|           ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
             |           ^
          652|             let

       … while evaluating attribute 'postInstall' of derivation 'python3.14-esphome-2026.6.2'
         at .../nixpkgs/pkgs/development/python-modules/esphome/default.nix:203:3:
          202|   # FIXME: lib.getExe' argcomplete "register-python-argcomplete" fails due to infinite recursion
          203|   postInstall =
             |   ^
          204|     let

       … from call site
         at .../nixpkgs/pkgs/development/python-modules/esphome/default.nix:207:5:
          206|     in
          207|     lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
             |     ^
          208|       installShellCompletion --cmd esphome \

       … while calling 'optionalString'
         at .../nixpkgs/lib/strings.nix:776:26:
          775|   */
          776|   optionalString = cond: string: if cond then string else "";
             |                          ^
          777|

       … while evaluating string
         at .../nixpkgs/lib/strings.nix:776:47:
          775|   */
          776|   optionalString = cond: string: if cond then string else "";
             |                                               ^
          777|

       … while evaluating argcomplete
         at .../nixpkgs/pkgs/development/python-modules/esphome/default.nix:209:20:
          208|       installShellCompletion --cmd esphome \
          209|         --bash <(${argcomplete}/bin/register-python-argcomplete -s bash $out/bin/esphome) \
             |                    ^
          210|         --fish <(${argcomplete}/bin/register-python-argcomplete -s fish $out/bin/esphome) \

       … from call site
         at .../nixpkgs/pkgs/development/python-modules/esphome/default.nix:205:21:
          204|     let
          205|       argcomplete = lib.getExe' argcomplete "register-python-argcomplete";
             |                     ^
          206|     in

       … while calling 'getExe''
         at .../nixpkgs/lib/meta.nix:573:8:
          572|   getExe' =
          573|     x: y:
             |        ^
          574|     assert assertMsg (isDerivation x)

       … from call site
         at .../nixpkgs/lib/meta.nix:574:12:
          573|     x: y:
          574|     assert assertMsg (isDerivation x)
             |            ^
          575|       "lib.meta.getExe': The first argument is of type ${typeOf x}, but it should be a derivation instead.";

       … while calling 'assertMsg'
         at .../nixpkgs/lib/asserts.nix:50:21:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || throw msg;
             |                     ^
           51|

       … while evaluating pred
         at .../nixpkgs/lib/asserts.nix:50:26:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || throw msg;
             |                          ^
           51|

       … from call site
         at .../nixpkgs/lib/meta.nix:574:23:
          573|     x: y:
          574|     assert assertMsg (isDerivation x)
             |                       ^
          575|       "lib.meta.getExe': The first argument is of type ${typeOf x}, but it should be a derivation instead.";

       … while calling 'isDerivation'
         at .../nixpkgs/lib/attrsets.nix:1417:18:
         1416|   */
         1417|   isDerivation = value: value.type or null == "derivation";
             |                  ^
         1418|

       … while evaluating an expression to select 'type' on it
         at .../nixpkgs/lib/attrsets.nix:1417:25:
         1416|   */
         1417|   isDerivation = value: value.type or null == "derivation";
             |                         ^
         1418|

       … while evaluating value
         at .../nixpkgs/lib/attrsets.nix:1417:25:
         1416|   */
         1417|   isDerivation = value: value.type or null == "derivation";
             |                         ^
         1418|

       error: infinite recursion encountered
       at .../nixpkgs/lib/attrsets.nix:1417:25:
         1416|   */
         1417|   isDerivation = value: value.type or null == "derivation";
             |                         ^
         1418|

       note: trace involved the following derivations:
       derivation 'python3.14-esphome-2026.6.2'

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535642
