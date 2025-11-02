From: "soulwhisper" <soulwhisper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alsa-lib not supported on aarch64-darwin
Date: Sun, 02 Nov 2025 10:43:05 +0000
Message-ID: <457768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457768
X-GitHub-Login: soulwhisper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

While building my nix-darwin packages with latest unstable updates, I notice this error twice.

It seems that alsa-lib not support 'aarch64-darwin'. How can I fix it?

### Steps to reproduce

My repo [link](https://github.com/soulwhisper/nix-config), update flakes lockfile and run 'just darwin build'.

### Expected behaviour

Darwin build should have no errors.

### Screenshots

_No response_

### Relevant log output

```console
2025-11-02T01:49:36.1507540Z evaluating file '«github:nixos/nixpkgs/a7fc11be66bdfb5cdde611ee5ce381c183da8386?narHash=sha256-QoJjGd4NstnyOG4mm4KXF%2BweBzA2AH/7gn1Pmpfcb0A%3D»/pkgs/by-name/al/alsa-lib/package.nix'
2025-11-02T01:49:36.1660040Z error:
2025-11-02T01:49:36.2000540Z        … while calling the 'derivationStrict' builtin
2025-11-02T01:49:36.2002040Z          at «nix-internal»/derivation-internal.nix:37:12:
2025-11-02T01:49:36.2003260Z            36|
2025-11-02T01:49:36.2004560Z            37|   strict = derivationStrict drvAttrs;
2025-11-02T01:49:36.2004910Z              |            ^
2025-11-02T01:49:36.2005170Z            38|
2025-11-02T01:49:36.2005260Z 
2025-11-02T01:49:36.2005750Z        … while evaluating derivation 'darwin-system-25.05.000eadb'
2025-11-02T01:49:36.2006720Z          whose name attribute is located at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/pkgs/stdenv/generic/make-derivation.nix:480:13
2025-11-02T01:49:36.2007400Z 
2025-11-02T01:49:36.2007750Z        … while evaluating attribute 'activationScript' of derivation 'darwin-system-25.05.000eadb'
2025-11-02T01:49:36.2008640Z          at «github:LnL7/nix-darwin/000eadb231812ad6ea6aebd7526974aaf4e79355?narHash=sha256-4XifSIHfpJKcCf5bZZRhj8C4aCpjNBaE3kXr02s4rHU%3D»/modules/system/default.nix:97:7:
2025-11-02T01:49:36.2009240Z            96|
2025-11-02T01:49:36.2009510Z            97|       activationScript = cfg.activationScripts.script.text;
2025-11-02T01:49:36.2009870Z              |       ^
2025-11-02T01:49:36.2010080Z            98|
2025-11-02T01:49:36.2010200Z 
2025-11-02T01:49:36.2010340Z        … from call site
2025-11-02T01:49:36.2011010Z          at «github:LnL7/nix-darwin/000eadb231812ad6ea6aebd7526974aaf4e79355?narHash=sha256-4XifSIHfpJKcCf5bZZRhj8C4aCpjNBaE3kXr02s4rHU%3D»/modules/system/default.nix:97:26:
2025-11-02T01:49:36.2011600Z            96|
2025-11-02T01:49:36.2011900Z            97|       activationScript = cfg.activationScripts.script.text;
2025-11-02T01:49:36.2012210Z              |                          ^
2025-11-02T01:49:36.2012480Z            98|
2025-11-02T01:49:36.2012620Z 
2025-11-02T01:49:36.2012850Z        … while calling anonymous lambda
2025-11-02T01:49:36.2013570Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/attrsets.nix:1182:17:
2025-11-02T01:49:36.2014200Z          1181|         mapAttrs (
2025-11-02T01:49:36.2014450Z          1182|           name: value:
2025-11-02T01:49:36.2014730Z              |                 ^
2025-11-02T01:49:36.2015130Z          1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
2025-11-02T01:49:36.2015460Z 
2025-11-02T01:49:36.2015600Z        … from call site
2025-11-02T01:49:36.2016280Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/attrsets.nix:1183:85:
2025-11-02T01:49:36.2016870Z          1182|           name: value:
2025-11-02T01:49:36.2017270Z          1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
2025-11-02T01:49:36.2017730Z              |                                                                                     ^
2025-11-02T01:49:36.2018010Z          1184|         );
2025-11-02T01:49:36.2018160Z 
2025-11-02T01:49:36.2018280Z        … while calling anonymous lambda
2025-11-02T01:49:36.2019010Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:273:71:
2025-11-02T01:49:36.2019690Z           272|           # For definitions that have an associated option
2025-11-02T01:49:36.2020120Z           273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
2025-11-02T01:49:36.2020550Z              |                                                                       ^
2025-11-02T01:49:36.2020810Z           274|
2025-11-02T01:49:36.2020940Z 
2025-11-02T01:49:36.2021100Z        … while evaluating the attribute 'value'
2025-11-02T01:49:36.2022510Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1083:7:
2025-11-02T01:49:36.2023780Z          1082|     // {
2025-11-02T01:49:36.2024500Z          1083|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
2025-11-02T01:49:36.2024900Z              |       ^
2025-11-02T01:49:36.2025180Z          1084|       inherit (res.defsFinal') highestPrio;
2025-11-02T01:49:36.2025390Z 
2025-11-02T01:49:36.2025850Z        … while evaluating the option `system.activationScripts.script.text':
2025-11-02T01:49:36.2026090Z 
2025-11-02T01:49:36.2026240Z        … while evaluating the attribute 'mergedValue'
2025-11-02T01:49:36.2027010Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1130:5:
2025-11-02T01:49:36.2027730Z          1129|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
2025-11-02T01:49:36.2028140Z          1130|     mergedValue =
2025-11-02T01:49:36.2028390Z              |     ^
2025-11-02T01:49:36.2028610Z          1131|       if isDefined then
2025-11-02T01:49:36.2028790Z 
2025-11-02T01:49:36.2028970Z        … while evaluating a branch condition
2025-11-02T01:49:36.2029660Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1131:7:
2025-11-02T01:49:36.2030260Z          1130|     mergedValue =
2025-11-02T01:49:36.2030510Z          1131|       if isDefined then
2025-11-02T01:49:36.2030780Z              |       ^
2025-11-02T01:49:36.2031040Z          1132|         if all (def: type.check def.value) defsFinal then
2025-11-02T01:49:36.2031220Z 
2025-11-02T01:49:36.2031390Z        … while evaluating the attribute 'values'
2025-11-02T01:49:36.2032130Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1124:9:
2025-11-02T01:49:36.2032740Z          1123|       {
2025-11-02T01:49:36.2032910Z          1124|         values = defs''';
2025-11-02T01:49:36.2033150Z              |         ^
2025-11-02T01:49:36.2033440Z          1125|         inherit (defs'') highestPrio;
2025-11-02T01:49:36.2033600Z 
2025-11-02T01:49:36.2033770Z        … while evaluating a branch condition
2025-11-02T01:49:36.2034490Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1118:11:
2025-11-02T01:49:36.2035100Z          1117|           # Avoid sorting if we don't have to.
2025-11-02T01:49:36.2035490Z          1118|           if any (def: def.value._type or "" == "order") defs''.values then
2025-11-02T01:49:36.2035840Z              |           ^
2025-11-02T01:49:36.2036100Z          1119|             sortProperties defs''.values
2025-11-02T01:49:36.2036300Z 
2025-11-02T01:49:36.2036460Z        … while calling the 'any' builtin
2025-11-02T01:49:36.2037140Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1118:14:
2025-11-02T01:49:36.2037780Z          1117|           # Avoid sorting if we don't have to.
2025-11-02T01:49:36.2038130Z          1118|           if any (def: def.value._type or "" == "order") defs''.values then
2025-11-02T01:49:36.2038450Z              |              ^
2025-11-02T01:49:36.2038740Z          1119|             sortProperties defs''.values
2025-11-02T01:49:36.2039080Z 
2025-11-02T01:49:36.2039280Z        … while evaluating the attribute 'values'
2025-11-02T01:49:36.2039990Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1251:7:
2025-11-02T01:49:36.2040560Z          1250|     {
2025-11-02T01:49:36.2040940Z          1251|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
2025-11-02T01:49:36.2041720Z              |       ^
2025-11-02T01:49:36.2041940Z          1252|       inherit highestPrio;
2025-11-02T01:49:36.2042130Z 
2025-11-02T01:49:36.2042460Z        … while calling the 'concatMap' builtin
2025-11-02T01:49:36.2043130Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1251:16:
2025-11-02T01:49:36.2043730Z          1250|     {
2025-11-02T01:49:36.2044120Z          1251|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
2025-11-02T01:49:36.2044500Z              |                ^
2025-11-02T01:49:36.2044780Z          1252|       inherit highestPrio;
2025-11-02T01:49:36.2044960Z 
2025-11-02T01:49:36.2045090Z        … while calling the 'concatMap' builtin
2025-11-02T01:49:36.2045820Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1098:17:
2025-11-02T01:49:36.2046440Z          1097|         # Process mkMerge and mkIf properties.
2025-11-02T01:49:36.2046770Z          1098|         defs' = concatMap (
2025-11-02T01:49:36.2047040Z              |                 ^
2025-11-02T01:49:36.2047260Z          1099|           m:
2025-11-02T01:49:36.2047430Z 
2025-11-02T01:49:36.2047590Z        … while calling anonymous lambda
2025-11-02T01:49:36.2048260Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1099:11:
2025-11-02T01:49:36.2048880Z          1098|         defs' = concatMap (
2025-11-02T01:49:36.2049170Z          1099|           m:
2025-11-02T01:49:36.2049400Z              |           ^
2025-11-02T01:49:36.2049680Z          1100|           map (
2025-11-02T01:49:36.2049800Z 
2025-11-02T01:49:36.2049960Z        … while calling the 'map' builtin
2025-11-02T01:49:36.2050590Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1100:11:
2025-11-02T01:49:36.2051160Z          1099|           m:
2025-11-02T01:49:36.2051440Z          1100|           map (
2025-11-02T01:49:36.2051700Z              |           ^
2025-11-02T01:49:36.2051910Z          1101|             value:
2025-11-02T01:49:36.2052080Z 
2025-11-02T01:49:36.2052540Z        … while evaluating definitions from `/nix/store/nl3nyw88wc079h7d8y91a5g3n06xxdn2-source/modules/system/activation-scripts.nix':
2025-11-02T01:49:36.2052980Z 
2025-11-02T01:49:36.2053080Z        … from call site
2025-11-02T01:49:36.2053760Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1109:80:
2025-11-02T01:49:36.2054380Z          1108|               }
2025-11-02T01:49:36.2054790Z          1109|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
2025-11-02T01:49:36.2055290Z              |                                                                                ^
2025-11-02T01:49:36.2055580Z          1110|         ) defs;
2025-11-02T01:49:36.2055750Z 
2025-11-02T01:49:36.2055910Z        … while calling 'dischargeProperties'
2025-11-02T01:49:36.2056650Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1202:5:
2025-11-02T01:49:36.2057240Z          1201|   dischargeProperties =
2025-11-02T01:49:36.2057520Z          1202|     def:
2025-11-02T01:49:36.2057720Z              |     ^
2025-11-02T01:49:36.2057950Z          1203|     if def._type or "" == "merge" then
2025-11-02T01:49:36.2058100Z 
2025-11-02T01:49:36.2058220Z        … while evaluating a branch condition
2025-11-02T01:49:36.2058920Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1203:5:
2025-11-02T01:49:36.2060160Z          1202|     def:
2025-11-02T01:49:36.2060390Z          1203|     if def._type or "" == "merge" then
2025-11-02T01:49:36.2060830Z              |     ^
2025-11-02T01:49:36.2061380Z          1204|       concatMap dischargeProperties def.contents
2025-11-02T01:49:36.2061610Z 
2025-11-02T01:49:36.2061860Z        … while evaluating the attribute 'value'
2025-11-02T01:49:36.2062600Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:770:21:
2025-11-02T01:49:36.2063190Z           769|             inherit (module) file;
2025-11-02T01:49:36.2063500Z           770|             inherit value;
2025-11-02T01:49:36.2063750Z              |                     ^
2025-11-02T01:49:36.2064030Z           771|           }) module.config
2025-11-02T01:49:36.2064220Z 
2025-11-02T01:49:36.2064330Z        … from call site
2025-11-02T01:49:36.2065090Z          at «github:LnL7/nix-darwin/000eadb231812ad6ea6aebd7526974aaf4e79355?narHash=sha256-4XifSIHfpJKcCf5bZZRhj8C4aCpjNBaE3kXr02s4rHU%3D»/modules/system/activation-scripts.nix:121:9:
2025-11-02T01:49:36.2065810Z           120|       ${cfg.activationScripts.users.text}
2025-11-02T01:49:36.2066140Z           121|       ${cfg.activationScripts.applications.text}
2025-11-02T01:49:36.2066480Z              |         ^
2025-11-02T01:49:36.2066680Z           122|       ${cfg.activationScripts.pam.text}
2025-11-02T01:49:36.2066850Z 
2025-11-02T01:49:36.2066960Z        … while calling anonymous lambda
2025-11-02T01:49:36.2067570Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/attrsets.nix:1182:17:
2025-11-02T01:49:36.2068100Z          1181|         mapAttrs (
2025-11-02T01:49:36.2068340Z          1182|           name: value:
2025-11-02T01:49:36.2068620Z              |                 ^
2025-11-02T01:49:36.2069010Z          1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
2025-11-02T01:49:36.2069340Z 
2025-11-02T01:49:36.2069440Z        … from call site
2025-11-02T01:49:36.2070020Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/attrsets.nix:1183:85:
2025-11-02T01:49:36.2070560Z          1182|           name: value:
2025-11-02T01:49:36.2070900Z          1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
2025-11-02T01:49:36.2071280Z              |                                                                                     ^
2025-11-02T01:49:36.2071500Z          1184|         );
2025-11-02T01:49:36.2071620Z 
2025-11-02T01:49:36.2071720Z        … while calling anonymous lambda
2025-11-02T01:49:36.2072340Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:273:71:
2025-11-02T01:49:36.2072920Z           272|           # For definitions that have an associated option
2025-11-02T01:49:36.2073310Z           273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
2025-11-02T01:49:36.2073670Z              |                                                                       ^
2025-11-02T01:49:36.2073880Z           274|
2025-11-02T01:49:36.2073960Z 
2025-11-02T01:49:36.2074070Z        … while evaluating the attribute 'value'
2025-11-02T01:49:36.2074690Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1083:7:
2025-11-02T01:49:36.2075210Z          1082|     // {
2025-11-02T01:49:36.2075490Z          1083|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
2025-11-02T01:49:36.2076140Z              |       ^
2025-11-02T01:49:36.2076330Z          1084|       inherit (res.defsFinal') highestPrio;
2025-11-02T01:49:36.2076500Z 
2025-11-02T01:49:36.2076990Z        … while evaluating the option `system.activationScripts.applications.text':
2025-11-02T01:49:36.2077250Z 
2025-11-02T01:49:36.2077320Z        (10 duplicate frames omitted)
2025-11-02T01:49:36.2077460Z 
2025-11-02T01:49:36.2077820Z        … while evaluating definitions from `/nix/store/nl3nyw88wc079h7d8y91a5g3n06xxdn2-source/modules/system/applications.nix':
2025-11-02T01:49:36.2078200Z 
2025-11-02T01:49:36.2078280Z        … from call site
2025-11-02T01:49:36.2078850Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1109:80:
2025-11-02T01:49:36.2079490Z          1108|               }
2025-11-02T01:49:36.2079830Z          1109|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
2025-11-02T01:49:36.2080230Z              |                                                                                ^
2025-11-02T01:49:36.2080450Z          1110|         ) defs;
2025-11-02T01:49:36.2080560Z 
2025-11-02T01:49:36.2080690Z        … while calling 'dischargeProperties'
2025-11-02T01:49:36.2081330Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1202:5:
2025-11-02T01:49:36.2081870Z          1201|   dischargeProperties =
2025-11-02T01:49:36.2082060Z          1202|     def:
2025-11-02T01:49:36.2082210Z              |     ^
2025-11-02T01:49:36.2082400Z          1203|     if def._type or "" == "merge" then
2025-11-02T01:49:36.2082570Z 
2025-11-02T01:49:36.2082680Z        … while evaluating a branch condition
2025-11-02T01:49:36.2083310Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:1203:5:
2025-11-02T01:49:36.2083830Z          1202|     def:
2025-11-02T01:49:36.2084010Z          1203|     if def._type or "" == "merge" then
2025-11-02T01:49:36.2084210Z              |     ^
2025-11-02T01:49:36.2084410Z          1204|       concatMap dischargeProperties def.contents
2025-11-02T01:49:36.2084590Z 
2025-11-02T01:49:36.2084710Z        … while evaluating the attribute 'value'
2025-11-02T01:49:36.2085340Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/lib/modules.nix:770:21:
2025-11-02T01:49:36.2085870Z           769|             inherit (module) file;
2025-11-02T01:49:36.2086080Z           770|             inherit value;
2025-11-02T01:49:36.2086270Z              |                     ^
2025-11-02T01:49:36.2086460Z           771|           }) module.config
2025-11-02T01:49:36.2086600Z 
2025-11-02T01:49:36.2086740Z        … while calling the 'getAttr' builtin
2025-11-02T01:49:36.2087080Z          at «nix-internal»/derivation-internal.nix:50:17:
2025-11-02T01:49:36.2087330Z            49|     value = commonAttrs // {
2025-11-02T01:49:36.2087590Z            50|       outPath = builtins.getAttr outputName strict;
2025-11-02T01:49:36.2087840Z              |                 ^
2025-11-02T01:49:36.2088040Z            51|       drvPath = strict.drvPath;
2025-11-02T01:49:36.2088190Z 
2025-11-02T01:49:36.2088310Z        … while calling the 'derivationStrict' builtin
2025-11-02T01:49:36.2088600Z          at «nix-internal»/derivation-internal.nix:37:12:
2025-11-02T01:49:36.2088830Z            36|
2025-11-02T01:49:36.2089060Z            37|   strict = derivationStrict drvAttrs;
2025-11-02T01:49:36.2089270Z              |            ^
2025-11-02T01:49:36.2089430Z            38|
2025-11-02T01:49:36.2089510Z 
2025-11-02T01:49:36.2098640Z        … while evaluating derivation 'system-applications'
2025-11-02T01:49:36.2099700Z          whose name attribute is located at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/pkgs/stdenv/generic/make-derivation.nix:480:13
2025-11-02T01:49:36.2100630Z 
2025-11-02T01:49:36.2101180Z        … while evaluating attribute 'passAsFile' of derivation 'system-applications'
2025-11-02T01:49:36.2102040Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/pkgs/build-support/trivial-builders/default.nix:81:9:
2025-11-02T01:49:36.2102670Z            80|         inherit buildCommand name;
2025-11-02T01:49:36.2103220Z            81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
2025-11-02T01:49:36.2103500Z              |         ^
2025-11-02T01:49:36.2103650Z            82|       }
2025-11-02T01:49:36.2103750Z 
2025-11-02T01:49:36.2103890Z        … while evaluating the attribute 'passAsFile'
2025-11-02T01:49:36.2104620Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/pkgs/build-support/buildenv/default.nix:113:9:
2025-11-02T01:49:36.2105240Z           112|         # XXX: The size is somewhat arbitrary
2025-11-02T01:49:36.2105610Z           113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
2025-11-02T01:49:36.2105920Z              |         ^
2025-11-02T01:49:36.2106080Z           114|       }
2025-11-02T01:49:36.2106170Z 
2025-11-02T01:49:36.2106290Z        … while evaluating a branch condition
2025-11-02T01:49:36.2106980Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/pkgs/build-support/buildenv/default.nix:113:22:
2025-11-02T01:49:36.2107610Z           112|         # XXX: The size is somewhat arbitrary
2025-11-02T01:49:36.2107960Z           113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
2025-11-02T01:49:36.2108330Z              |                      ^
2025-11-02T01:49:36.2108720Z           114|       }
2025-11-02T01:49:36.2108830Z 
2025-11-02T01:49:36.2109290Z        … in the argument of the not operator
2025-11-02T01:49:36.2110870Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/pkgs/build-support/buildenv/default.nix:113:52:
2025-11-02T01:49:36.2111850Z           112|         # XXX: The size is somewhat arbitrary
2025-11-02T01:49:36.2112270Z           113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
2025-11-02T01:49:36.2112890Z              |                                                    ^
2025-11-02T01:49:36.2113420Z           114|       }
2025-11-02T01:49:36.2113530Z 
2025-11-02T01:49:36.2113670Z        … while calling the 'lessThan' builtin
2025-11-02T01:49:36.2115060Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/pkgs/build-support/buildenv/default.nix:113:52:
2025-11-02T01:49:36.2116730Z           112|         # XXX: The size is somewhat arbitrary
2025-11-02T01:49:36.2117140Z           113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
2025-11-02T01:49:36.2118130Z              |                                                    ^
2025-11-02T01:49:36.2118370Z           114|       }
2025-11-02T01:49:36.2118480Z 
2025-11-02T01:49:36.2118840Z        … while calling the 'stringLength' builtin
2025-11-02T01:49:36.2119800Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/pkgs/build-support/buildenv/default.nix:113:25:
2025-11-02T01:49:36.2120680Z           112|         # XXX: The size is somewhat arbitrary
2025-11-02T01:49:36.2121060Z           113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
2025-11-02T01:49:36.2122920Z              |                         ^
2025-11-02T01:49:36.2123150Z           114|       }
2025-11-02T01:49:36.2123270Z 
2025-11-02T01:49:36.2123610Z        … while calling the 'toJSON' builtin
2025-11-02T01:49:36.2125570Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/pkgs/build-support/buildenv/default.nix:108:16:
2025-11-02T01:49:36.2126290Z           107|           ;
2025-11-02T01:49:36.2126530Z           108|         pkgs = builtins.toJSON chosenOutputs;
2025-11-02T01:49:36.2127430Z              |                ^
2025-11-02T01:49:36.2127770Z           109|         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);
2025-11-02T01:49:36.2129080Z 
2025-11-02T01:49:36.2129250Z        … while evaluating list element at index 19
2025-11-02T01:49:36.2129450Z 
2025-11-02T01:49:36.2129610Z        … while evaluating attribute 'paths'
2025-11-02T01:49:36.2130790Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/pkgs/build-support/buildenv/default.nix:68:7:
2025-11-02T01:49:36.2131540Z            67|     chosenOutputs = map (drv: {
2025-11-02T01:49:36.2131840Z            68|       paths =
2025-11-02T01:49:36.2132090Z              |       ^
2025-11-02T01:49:36.2132450Z            69|         # First add the usual output(s): respect if user has chosen explicitly,
2025-11-02T01:49:36.2132740Z 
2025-11-02T01:49:36.2132940Z        … while evaluating list element at index 0
2025-11-02T01:49:36.2133770Z          at «github:nixos/nixpkgs/daf6dc47aa4b44791372d6139ab7b25269184d55?narHash=sha256-wxX7u6D2rpkJLWkZ2E932SIvDJW8%2BON/0Yy8%2Ba5vsDU%3D»/pkgs/build-support/buildenv/default.nix:68:7:
2025-11-02T01:49:36.2134460Z            67|     chosenOutputs = map (drv: {
2025-11-02T01:49:36.2134690Z            68|       paths =
2025-11-02T01:49:36.2134860Z              |       ^
2025-11-02T01:49:36.2135120Z            69|         # First add the usual output(s): respect if user has chosen explicitly,
2025-11-02T01:49:36.2135370Z 
2025-11-02T01:49:36.2135500Z        … while calling the 'getAttr' builtin
2025-11-02T01:49:36.2135810Z          at «nix-internal»/derivation-internal.nix:50:17:
2025-11-02T01:49:36.2136110Z            49|     value = commonAttrs // {
2025-11-02T01:49:36.2136420Z            50|       outPath = builtins.getAttr outputName strict;
2025-11-02T01:49:36.2136740Z              |                 ^
2025-11-02T01:49:36.2137020Z            51|       drvPath = strict.drvPath;
2025-11-02T01:49:36.2137240Z 
2025-11-02T01:49:36.2137430Z        … while calling the 'derivationStrict' builtin
2025-11-02T01:49:36.2142780Z          at «nix-internal»/derivation-internal.nix:37:12:
2025-11-02T01:49:36.2143030Z            36|
2025-11-02T01:49:36.2143210Z            37|   strict = derivationStrict drvAttrs;
2025-11-02T01:49:36.2143440Z              |            ^
2025-11-02T01:49:36.2143620Z            38|
2025-11-02T01:49:36.2143710Z 
2025-11-02T01:49:36.2143860Z        … while evaluating derivation 'forge-mtg-2.0.06'
2025-11-02T01:49:36.2144750Z          whose name attribute is located at «github:nixos/nixpkgs/a7fc11be66bdfb5cdde611ee5ce381c183da8386?narHash=sha256-QoJjGd4NstnyOG4mm4KXF%2BweBzA2AH/7gn1Pmpfcb0A%3D»/pkgs/stdenv/generic/make-derivation.nix:544:13
2025-11-02T01:49:36.2145400Z 
2025-11-02T01:49:36.2145620Z        … while evaluating attribute 'preFixup' of derivation 'forge-mtg-2.0.06'
2025-11-02T01:49:36.2146410Z          at «github:nixos/nixpkgs/a7fc11be66bdfb5cdde611ee5ce381c183da8386?narHash=sha256-QoJjGd4NstnyOG4mm4KXF%2BweBzA2AH/7gn1Pmpfcb0A%3D»/pkgs/by-name/fo/forge-mtg/package.nix:105:3:
2025-11-02T01:49:36.2147050Z           104|
2025-11-02T01:49:36.2147260Z           105|   preFixup = ''
2025-11-02T01:49:36.2147480Z              |   ^
2025-11-02T01:49:36.2147830Z           106|     for commandToInstall in forge forge-adventure forge-adventure-editor; do
2025-11-02T01:49:36.2149210Z 
2025-11-02T01:49:36.2149340Z        … from call site
2025-11-02T01:49:36.2150270Z          at «github:nixos/nixpkgs/a7fc11be66bdfb5cdde611ee5ce381c183da8386?narHash=sha256-QoJjGd4NstnyOG4mm4KXF%2BweBzA2AH/7gn1Pmpfcb0A%3D»/pkgs/by-name/fo/forge-mtg/package.nix:111:11:
2025-11-02T01:49:36.2150940Z           110|         PREFIX_CMD="--prefix LD_LIBRARY_PATH : ${
2025-11-02T01:49:36.2151220Z           111|           lib.makeLibraryPath [
2025-11-02T01:49:36.2151450Z              |           ^
2025-11-02T01:49:36.2151650Z           112|             libGL
2025-11-02T01:49:36.2151800Z 
2025-11-02T01:49:36.2151930Z        … while calling 'makeSearchPathOutput'
2025-11-02T01:49:36.2152620Z          at «github:nixos/nixpkgs/a7fc11be66bdfb5cdde611ee5ce381c183da8386?narHash=sha256-QoJjGd4NstnyOG4mm4KXF%2BweBzA2AH/7gn1Pmpfcb0A%3D»/lib/strings.nix:605:21:
2025-11-02T01:49:36.2153190Z           604|   makeSearchPathOutput =
2025-11-02T01:49:36.2153430Z           605|     output: subDir: pkgs:
2025-11-02T01:49:36.2153660Z              |                     ^
2025-11-02T01:49:36.2157030Z           606|     makeSearchPath subDir (map (lib.getOutput output) pkgs);
2025-11-02T01:49:36.2157290Z 
2025-11-02T01:49:36.2157400Z        … from call site
2025-11-02T01:49:36.2158050Z          at «github:nixos/nixpkgs/a7fc11be66bdfb5cdde611ee5ce381c183da8386?narHash=sha256-QoJjGd4NstnyOG4mm4KXF%2BweBzA2AH/7gn1Pmpfcb0A%3D»/lib/strings.nix:606:5:
2025-11-02T01:49:36.2159490Z           605|     output: subDir: pkgs:
2025-11-02T01:49:36.2159800Z           606|     makeSearchPath subDir (map (lib.getOutput output) pkgs);
2025-11-02T01:49:36.2160100Z              |     ^
2025-11-02T01:49:36.2160290Z           607|
2025-11-02T01:49:36.2162010Z 
2025-11-02T01:49:36.2162150Z        … while calling 'makeSearchPath'
2025-11-02T01:49:36.2162900Z          at «github:nixos/nixpkgs/a7fc11be66bdfb5cdde611ee5ce381c183da8386?narHash=sha256-QoJjGd4NstnyOG4mm4KXF%2BweBzA2AH/7gn1Pmpfcb0A%3D»/lib/strings.nix:567:13:
2025-11-02T01:49:36.2164170Z           566|   makeSearchPath =
2025-11-02T01:49:36.2164580Z           567|     subDir: paths: concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
2025-11-02T01:49:36.2165520Z              |             ^
2025-11-02T01:49:36.2165840Z           568|
2025-11-02T01:49:36.2165980Z 
2025-11-02T01:49:36.2166200Z        … while calling the 'concatStringsSep' builtin
2025-11-02T01:49:36.2166920Z          at «github:nixos/nixpkgs/a7fc11be66bdfb5cdde611ee5ce381c183da8386?narHash=sha256-QoJjGd4NstnyOG4mm4KXF%2BweBzA2AH/7gn1Pmpfcb0A%3D»/lib/strings.nix:567:20:
2025-11-02T01:49:36.2167510Z           566|   makeSearchPath =
2025-11-02T01:49:36.2167880Z           567|     subDir: paths: concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
2025-11-02T01:49:36.2168250Z              |                    ^
2025-11-02T01:49:36.2168440Z           568|
2025-11-02T01:49:36.2168530Z 
2025-11-02T01:49:36.2168640Z        … while calling anonymous lambda
2025-11-02T01:49:36.2169310Z          at «github:nixos/nixpkgs/a7fc11be66bdfb5cdde611ee5ce381c183da8386?narHash=sha256-QoJjGd4NstnyOG4mm4KXF%2BweBzA2AH/7gn1Pmpfcb0A%3D»/lib/strings.nix:567:47:
2025-11-02T01:49:36.2169870Z           566|   makeSearchPath =
2025-11-02T01:49:36.2170250Z           567|     subDir: paths: concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
2025-11-02T01:49:36.2170650Z              |                                               ^
2025-11-02T01:49:36.2170850Z           568|
2025-11-02T01:49:36.2170940Z 
2025-11-02T01:49:36.2171060Z        … in the condition of the assert statement
2025-11-02T01:49:36.2171760Z          at «github:nixos/nixpkgs/a7fc11be66bdfb5cdde611ee5ce381c183da8386?narHash=sha256-QoJjGd4NstnyOG4mm4KXF%2BweBzA2AH/7gn1Pmpfcb0A%3D»/lib/customisation.nix:412:15:
2025-11-02T01:49:36.2172350Z           411|             outPath =
2025-11-02T01:49:36.2172570Z           412|               assert condition;
2025-11-02T01:49:36.2172790Z              |               ^
2025-11-02T01:49:36.2173440Z           413|               drv.${outputName}.outPath;
2025-11-02T01:49:36.2173620Z 
2025-11-02T01:49:36.2173760Z        … while evaluating the attribute 'handled'
2025-11-02T01:49:36.2174690Z          at «github:nixos/nixpkgs/a7fc11be66bdfb5cdde611ee5ce381c183da8386?narHash=sha256-QoJjGd4NstnyOG4mm4KXF%2BweBzA2AH/7gn1Pmpfcb0A%3D»/pkgs/stdenv/generic/check-meta.nix:749:9:
2025-11-02T01:49:36.2175360Z           748|         # or, alternatively, just output a warning message.
2025-11-02T01:49:36.2175600Z           749|         handled = (
2025-11-02T01:49:36.2175790Z              |         ^
2025-11-02T01:49:36.2175970Z           750|           if valid == "yes" then
2025-11-02T01:49:36.2176120Z 
2025-11-02T01:49:36.2176210Z        … from call site
2025-11-02T01:49:36.2176890Z          at «github:nixos/nixpkgs/a7fc11be66bdfb5cdde611ee5ce381c183da8386?narHash=sha256-QoJjGd4NstnyOG4mm4KXF%2BweBzA2AH/7gn1Pmpfcb0A%3D»/pkgs/stdenv/generic/check-meta.nix:753:14:
2025-11-02T01:49:36.2177570Z           752|           else if valid == "no" then
2025-11-02T01:49:36.2177940Z           753|             (handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; })
2025-11-02T01:49:36.2178280Z              |              ^
2025-11-02T01:49:36.2178500Z           754|           else if valid == "warn" then
2025-11-02T01:49:36.2178660Z 
2025-11-02T01:49:36.2178780Z        … while calling 'handleEvalIssue'
2025-11-02T01:49:36.2179450Z          at «github:nixos/nixpkgs/a7fc11be66bdfb5cdde611ee5ce381c183da8386?narHash=sha256-QoJjGd4NstnyOG4mm4KXF%2BweBzA2AH/7gn1Pmpfcb0A%3D»/pkgs/stdenv/generic/check-meta.nix:316:5:
2025-11-02T01:49:36.2180030Z           315|     { meta, attrs }:
2025-11-02T01:49:36.2180220Z           316|     {
2025-11-02T01:49:36.2180360Z              |     ^
2025-11-02T01:49:36.2180510Z           317|       reason,
2025-11-02T01:49:36.2180620Z 
2025-11-02T01:49:36.2180720Z        … while calling the 'throw' builtin
2025-11-02T01:49:36.2181420Z          at «github:nixos/nixpkgs/a7fc11be66bdfb5cdde611ee5ce381c183da8386?narHash=sha256-QoJjGd4NstnyOG4mm4KXF%2BweBzA2AH/7gn1Pmpfcb0A%3D»/pkgs/stdenv/generic/check-meta.nix:333:5:
2025-11-02T01:49:36.2182000Z           332|     in
2025-11-02T01:49:36.2182160Z           333|     handler msg;
2025-11-02T01:49:36.2182320Z              |     ^
2025-11-02T01:49:36.2182470Z           334|
2025-11-02T01:49:36.2182550Z 
2025-11-02T01:49:36.2183110Z        error: Package ‘alsa-lib-1.2.14’ in /nix/store/7yzwp99zg2qsv3pwf3b4jariqxfid8n7-source/pkgs/by-name/al/alsa-lib/package.nix:49 is not available on the requested hostPlatform:
2025-11-02T01:49:36.2183690Z          hostPlatform.system = "aarch64-darwin"
2025-11-02T01:49:36.2183920Z          package.meta.platforms = [
2025-11-02T01:49:36.2184130Z            "aarch64-linux"
2025-11-02T01:49:36.2184310Z            "armv5tel-linux"
2025-11-02T01:49:36.2184480Z            "armv6l-linux"
2025-11-02T01:49:36.2184650Z            "armv7a-linux"
2025-11-02T01:49:36.2184810Z            "armv7l-linux"
2025-11-02T01:49:36.2184980Z            "i686-linux"
2025-11-02T01:49:36.2185140Z            "loongarch64-linux"
2025-11-02T01:49:36.2185310Z            "m68k-linux"
2025-11-02T01:49:36.2185470Z            "microblaze-linux"
2025-11-02T01:49:36.2185660Z            "microblazeel-linux"
2025-11-02T01:49:36.2185830Z            "mips-linux"
2025-11-02T01:49:36.2185990Z            "mips64-linux"
2025-11-02T01:49:36.2186150Z            "mips64el-linux"
2025-11-02T01:49:36.2186330Z            "mipsel-linux"
2025-11-02T01:49:36.2186490Z            "powerpc-linux"
2025-11-02T01:49:36.2186660Z            "powerpc64-linux"
2025-11-02T01:49:36.2186830Z            "powerpc64le-linux"
2025-11-02T01:49:36.2187010Z            "riscv32-linux"
2025-11-02T01:49:36.2187170Z            "riscv64-linux"
2025-11-02T01:49:36.2187320Z            "s390-linux"
2025-11-02T01:49:36.2187470Z            "s390x-linux"
2025-11-02T01:49:36.2187630Z            "x86_64-linux"
2025-11-02T01:49:36.2187780Z            "i686-freebsd"
2025-11-02T01:49:36.2188130Z            "x86_64-freebsd"
2025-11-02T01:49:36.2188300Z            "aarch64-freebsd"
2025-11-02T01:49:36.2189040Z          ]
2025-11-02T01:49:36.2189190Z          package.meta.badPlatforms = [ ]
2025-11-02T01:49:36.2213750Z        , refusing to evaluate.
2025-11-02T01:49:36.2214170Z 
2025-11-02T01:49:36.2214420Z        a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
2025-11-02T01:49:36.2214810Z           for a single invocation of the nix tools.
2025-11-02T01:49:36.2214970Z 
2025-11-02T01:49:36.2215060Z             $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
2025-11-02T01:49:36.2215220Z 
2025-11-02T01:49:36.2215380Z           Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
2025-11-02T01:49:36.2215820Z                 then pass `--impure` in order to allow use of environment variables.
2025-11-02T01:49:36.2216040Z 
2025-11-02T01:49:36.2216120Z        b) For `nixos-rebuild` you can set
2025-11-02T01:49:36.2216400Z          { nixpkgs.config.allowUnsupportedSystem = true; }
2025-11-02T01:49:36.2216670Z        in configuration.nix to override this.
2025-11-02T01:49:36.2216820Z 
2025-11-02T01:49:36.2216990Z        c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
2025-11-02T01:49:36.2217290Z          { allowUnsupportedSystem = true; }
2025-11-02T01:49:36.2217540Z        to ~/.config/nixpkgs/config.nix.
```

### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/l6dvcwx15645vi6dj9i8b3h7w4dzai0p-source

### Notify maintainers

@L-as 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457768
