From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpd: allow setting null db_file
Date: Sat, 07 Feb 2026 22:23:36 +0000
Message-ID: <485884.c3865647552@nixpkgs.nixlore.dev>
In-Reply-To: <485884@nixpkgs.nixlore.dev>
References: <485884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485884#issuecomment-3865647552
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, no. Doesn't work after all. Rendering the config with `db_file = null` results in the following trace.

```
❯ nix eval '.#nixosConfigurations.kitchen.config.systemd.services.mpd.serviceConfig' --show-trace
error:
       … while calling anonymous lambda
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:284:71:
          283|           # For definitions that have an associated option
          284|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          285|

       … while evaluating the attribute 'value'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1160:7:
         1159|     // {
         1160|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1161|       inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1160:15:
         1159|     // {
         1160|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |               ^
         1161|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.mpd.serviceConfig':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1234:5:
         1233|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1234|     mergedValue =
             |     ^
         1235|       if isDefined then

       … while evaluating isDefined
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1235:10:
         1234|     mergedValue =
         1235|       if isDefined then
             |          ^
         1236|         if type.merge ? v2 then

       … while evaluating defsFinal
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1296:17:
         1295|
         1296|     isDefined = defsFinal != [ ];
             |                 ^
         1297|

       … while evaluating the attribute 'values'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1228:9:
         1227|       {
         1228|         values = defsSorted;
             |         ^
         1229|         inherit (defsFiltered) highestPrio;

       … while calling the 'any' builtin
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1222:14:
         1221|           # Avoid sorting if we don't have to.
         1222|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |              ^
         1223|             sortProperties defsFiltered.values

       … while evaluating the second argument passed to builtins.any

       … while evaluating the attribute 'values'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1402:7:
         1401|     {
         1402|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1403|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1402:16:
         1401|     {
         1402|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1403|       inherit highestPrio;

       … while evaluating the second argument passed to builtins.concatMap

       … while calling the 'concatMap' builtin
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1202:26:
         1201|         # Process mkMerge and mkIf properties.
         1202|         defsNormalized = concatMap (
             |                          ^
         1203|           m:

       … while calling anonymous lambda
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1203:11:
         1202|         defsNormalized = concatMap (
         1203|           m:
             |           ^
         1204|           map (

       … while calling the 'map' builtin
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1204:11:
         1203|           m:
         1204|           map (
             |           ^
         1205|             value:

       … while evaluating the second argument passed to builtins.map

       … while calling the 'addErrorContext' builtin
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1213:14:
         1212|               }
         1213|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |              ^
         1214|         ) defs;

       … while evaluating definitions from `/nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/nixos/modules/system/boot/systemd.nix':

       … from call site
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1213:80:
         1212|               }
         1213|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1214|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1353:5:
         1352|   dischargeProperties =
         1353|     def:
             |     ^
         1354|     if def._type or "" == "merge" then

       … while calling the 'isBool' builtin
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1357:10:
         1356|     else if def._type or "" == "if" then
         1357|       if isBool def.condition then
             |          ^
         1358|         if def.condition then dischargeProperties def.content else [ ]

       … while evaluating the attribute 'condition'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1513:13:
         1512|     _type = "if";
         1513|     inherit condition content;
             |             ^
         1514|   };

       … while evaluating the attribute 'condition'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1513:13:
         1512|     _type = "if";
         1513|     inherit condition content;
             |             ^
         1514|   };

       … from call site
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/nixos/lib/systemd-unit-options.nix:485:23:
          484|       config = mkMerge [
          485|         (mkIf (config.preStart != "") rec {
             |                       ^
          486|           jobScripts = makeJobScript {

       … while calling anonymous lambda
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:284:71:
          283|           # For definitions that have an associated option
          284|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          285|

       … while evaluating the attribute 'value'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1160:7:
         1159|     // {
         1160|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1161|       inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1160:15:
         1159|     // {
         1160|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |               ^
         1161|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.mpd.preStart':

       (14 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/nixos/modules/services/audio/mpd.nix':

       … from call site
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1213:80:
         1212|               }
         1213|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1214|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1353:5:
         1352|   dischargeProperties =
         1353|     def:
             |     ^
         1354|     if def._type or "" == "merge" then

       … while evaluating an expression to select '_type' on it
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1354:8:
         1353|     def:
         1354|     if def._type or "" == "merge" then
             |        ^
         1355|       concatMap dischargeProperties def.contents

       … while evaluating def
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:1354:8:
         1353|     def:
         1354|     if def._type or "" == "merge" then
             |        ^
         1355|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/modules.nix:847:21:
          846|             inherit (module) file;
          847|             inherit value;
             |                     ^
          848|           }) module.config

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while evaluating the second argument passed to builtins.getAttr

       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'mpd.conf'
         whose name attribute is located at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/pkgs/stdenv/generic/make-derivation.nix:536:13
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/pkgs/stdenv/generic/make-derivation.nix:536:13:
          535|           // {
          536|             ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
             |             ^
          537|               let

       … while evaluating attribute 'text' of derivation 'mpd.conf'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/pkgs/build-support/trivial-builders/default.nix:129:13:
          128|           inherit
          129|             text
             |             ^
          130|             executable

       … while calling the 'concatStringsSep' builtin
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/nixos/modules/services/audio/mpd.nix:58:7:
           57|     ''
           58|     + lib.concatStringsSep "\n" (
             |       ^
           59|       mkKeyValue (

       … while evaluating the second argument (the list of strings to concat) passed to builtins.concatStringsSep

       … from call site
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/nixos/modules/services/audio/mpd.nix:66:10:
           65|       )
           66|       ++ lib.flatten (
             |          ^
           67|         lib.mapAttrsToList (

       … while calling 'flatten'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/lists.nix:439:13:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |             ^
          440|

       … while calling the 'concatMap' builtin
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/lists.nix:439:33:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                 ^
          440|

       … while calling anonymous lambda
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/lists.nix:439:44:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                            ^
          440|

       … from call site
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/lists.nix:439:47:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                               ^
          440|

       … while calling 'flatten'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/lists.nix:439:13:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |             ^
          440|

       … while calling the 'isList' builtin
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/lists.nix:439:19:
          438|   */
          439|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                   ^
          440|

       … while calling anonymous lambda
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/nixos/modules/services/audio/mpd.nix:68:14:
           67|         lib.mapAttrsToList (
           68|           n: v: if builtins.isList v then (map (b: processSingleBlock n b) v) else (processSingleBlock n v)
             |              ^
           69|         ) blocks

       … from call site
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/nixos/modules/services/audio/mpd.nix:68:85:
           67|         lib.mapAttrsToList (
           68|           n: v: if builtins.isList v then (map (b: processSingleBlock n b) v) else (processSingleBlock n v)
             |                                                                                     ^
           69|         ) blocks

       … while calling 'processSingleBlock'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/nixos/modules/services/audio/mpd.nix:44:8:
           43|   processSingleBlock =
           44|     n: v:
             |        ^
           45|     [

       … while calling the 'map' builtin
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/nixos/modules/services/audio/mpd.nix:49:9:
           48|     # Add indentation, for better readability
           49|     ++ (map (l: "    " + l) (mkKeyValue v))
             |         ^
           50|     ++ [ "}" ];

       … while evaluating the second argument passed to builtins.map

       … from call site
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/nixos/modules/services/audio/mpd.nix:49:30:
           48|     # Add indentation, for better readability
           49|     ++ (map (l: "    " + l) (mkKeyValue v))
             |                              ^
           50|     ++ [ "}" ];

       … while calling 'mkKeyValue'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/nixos/modules/services/audio/mpd.nix:16:5:
           15|   mkKeyValue =
           16|     a:
             |     ^
           17|     lib.mapAttrsToList (

       … from call site
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/nixos/modules/services/audio/mpd.nix:17:5:
           16|     a:
           17|     lib.mapAttrsToList (
             |     ^
           18|       k: v:

       … while calling 'mapAttrsToList'
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/attrsets.nix:1085:23:
         1084|   */
         1085|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                       ^
         1086|

       … while calling the 'attrValues' builtin
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/attrsets.nix:1085:30:
         1084|   */
         1085|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                              ^
         1086|

       … while evaluating the argument passed to builtins.attrValues

       … while calling the 'mapAttrs' builtin
         at /nix/store/3fazkjp70wxxzxiydf44m09bj0bpg95y-source/lib/attrsets.nix:1085:42:
         1084|   */
         1085|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                                          ^
         1086|

       … while evaluating the second argument passed to builtins.mapAttrs

       error: expected a set but found null: null

       note: trace involved the following derivations:
       derivation 'mpd.conf'
```

```nix
  services.mpd = {
    enable = true;
    openFirewall = true;

    # run as chaos user so the pipewire user session can be reached
    user = "chaos";
    group = "users";

    # start on boot, so music contiues playing if it was playing before
    startWhenNeeded = false;

    settings = {
      # listen dualstacked
      bind_to_address = "[::]";

      # load music from the nfs share
      music_directory = "/media/music";

      audio_output = [
        {
          type = "pipewire";
          name = "Pipewire";
        }
        {
          type = "fifo";
          name = "Snapcast";
          path = "/run/snapserver/mpd";
          format = "48000:16:2";
          mixer_type = "software";
        }
      ];

      zeroconf_enabled = "yes";
      zeroconf_name = config.networking.hostName;

      db_file = null;
      database = [
        {
          plugin = "proxy";
          host = "foo.local";
        }
      ];
    };
  };
```
