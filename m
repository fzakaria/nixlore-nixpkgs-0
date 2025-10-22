From: "wangxiaoerYah" <wangxiaoerYah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: Type Error
Date: Wed, 22 Oct 2025 07:26:02 +0000
Message-ID: <454334.c3430821336@nixpkgs.nixlore.dev>
In-Reply-To: <454334@nixpkgs.nixlore.dev>
References: <454334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454334#issuecomment-3430821336
X-GitHub-Login: wangxiaoerYah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reproduce:
> ```nix
> (lib.nixosSystem {
>   modules = [
>     {
>       nixpkgs.hostPlatform = "x86_64-linux";
>       networking.wireguard.interfaces."wg0".fwMark = "0x6e6978";
>       networking.wireguard.useNetworkd = true;
>     }
>   ];
> }).config.systemd.network.netdevs."40-wg0".wireguardConfig;
> ```
test.nix:
```
let
  nixpkgs = import <nixpkgs> {};
  eval-config = import (nixpkgs.path + "/nixos/lib/eval-config.nix");
in
(eval-config {
  modules = [
    {
      nixpkgs.hostPlatform = "aarch64-linux";
      networking.wireguard.interfaces."wg0".fwMark = "0x6e6978";
      networking.wireguard.useNetworkd = true;
    }
  ];
}).config.systemd.network.netdevs."40-wg0".wireguardConfig

```
log:
```
error:
       … while evaluating the file '/test.nix':

       … while calling anonymous lambda

         at /nix/store/31ad2ycm75mbzawa94ch1pv1wancbwmc-nixpkgs-25.05-small/nixpkgs/lib/attrsets.nix:1182:17:

         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site

         at /nix/store/31ad2ycm75mbzawa94ch1pv1wancbwmc-nixpkgs-25.05-small/nixpkgs/lib/attrsets.nix:1183:85:

         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda

         at /nix/store/31ad2ycm75mbzawa94ch1pv1wancbwmc-nixpkgs-25.05-small/nixpkgs/lib/modules.nix:273:71:

          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the option `systemd.network.netdevs."40-wg0".wireguardConfig':

       … while calling anonymous lambda

         at /nix/store/31ad2ycm75mbzawa94ch1pv1wancbwmc-nixpkgs-25.05-small/nixpkgs/lib/modules.nix:1132:17:

         1131|       if isDefined then
         1132|         if all (def: type.check def.value) defsFinal then
             |                 ^
         1133|           type.merge loc defsFinal

       … from call site

         at /nix/store/31ad2ycm75mbzawa94ch1pv1wancbwmc-nixpkgs-25.05-small/nixpkgs/lib/modules.nix:1132:22:

         1131|       if isDefined then
         1132|         if all (def: type.check def.value) defsFinal then
             |                      ^
         1133|           type.merge loc defsFinal

       … while calling 'check'

         at /nix/store/31ad2ycm75mbzawa94ch1pv1wancbwmc-nixpkgs-25.05-small/nixpkgs/lib/types.nix:1456:57:

         1455|       # Augment the given type with an additional type check function.
         1456|       addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
             |                                                         ^
         1457|

       … from call site

         at /nix/store/31ad2ycm75mbzawa94ch1pv1wancbwmc-nixpkgs-25.05-small/nixpkgs/lib/types.nix:1456:80:

         1455|       # Augment the given type with an additional type check function.
         1456|       addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
             |                                                                                ^
         1457|

       … while calling 'checkUnitConfig'

         at /nix/store/31ad2ycm75mbzawa94ch1pv1wancbwmc-nixpkgs-25.05-small/nixpkgs/nixos/lib/systemd-lib.nix:282:20:

          281|   checkUnitConfig =
          282|     group: checks: attrs:
             |                    ^
          283|     let

       … while calling anonymous lambda

         at /nix/store/31ad2ycm75mbzawa94ch1pv1wancbwmc-nixpkgs-25.05-small/nixpkgs/nixos/lib/systemd-lib.nix:296:27:

          295|       )) attrs;
          296|       errors = concatMap (c: c group defs) checks;
             |                           ^
          297|     in

       … from call site

         at /nix/store/31ad2ycm75mbzawa94ch1pv1wancbwmc-nixpkgs-25.05-small/nixpkgs/nixos/lib/systemd-lib.nix:296:30:

          295|       )) attrs;
          296|       errors = concatMap (c: c group defs) checks;
             |                              ^
          297|     in

       … while calling 'assertRange'

         at /nix/store/31ad2ycm75mbzawa94ch1pv1wancbwmc-nixpkgs-25.05-small/nixpkgs/nixos/lib/systemd-lib.nix:205:28:

          204|   assertRange =
          205|     name: min: max: group: attr:
             |                            ^
          206|     optional (

       … from call site

         at /nix/store/31ad2ycm75mbzawa94ch1pv1wancbwmc-nixpkgs-25.05-small/nixpkgs/nixos/lib/systemd-lib.nix:206:5:

          205|     name: min: max: group: attr:
          206|     optional (
             |     ^
          207|       attr ? ${name} && !(min <= attr.${name} && max >= attr.${name})

       … while calling 'optional'

         at /nix/store/31ad2ycm75mbzawa94ch1pv1wancbwmc-nixpkgs-25.05-small/nixpkgs/lib/lists.nix:777:20:

          776|   */
          777|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                    ^
          778|

       error: cannot compare a string with an integer
```
