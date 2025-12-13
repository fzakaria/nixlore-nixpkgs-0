From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/podman: using virtualisation.podman.dockerCompat fails
Date: Sat, 13 Dec 2025 13:16:29 +0000
Message-ID: <470432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470432
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When enabling `virtualisation.podman.dockerCompat` in a NixOS configuration, the configuration can no longer be built.

### Steps to reproduce

Add the following snippet to your NixOS config & attempt to build it:
```nix
virtualisation.podman = {
  enable = true;
  dockerCompat = true;
};
```

### Expected behaviour

That a NixOS config with `dockerCompat` can be built like in NixOS 25.05

### Screenshots

_No response_

### Relevant log output

```console
warning: Git tree '/home/zocker/projects/server' is dirty
evaluation warning: 'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'
error:
       … while calling anonymous lambda
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/attrsets.nix:1691:14:
         1690|         zipAttrsWith (
         1691|           n: values:
             |              ^
         1692|           let

       … while calling the 'head' builtin
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while calling anonymous lambda
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/attrsets.nix:1188:17:
         1187|         mapAttrs (
         1188|           name: value:
             |                 ^
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/attrsets.nix:1189:85:
         1188|           name: value:
         1189|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1190|         );

       … while calling anonymous lambda
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:275:71:
          274|           # For definitions that have an associated option
          275|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          276|

       … while evaluating the attribute 'value'
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:1192:5:
         1191|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1192|     mergedValue =
             |     ^
         1193|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:1193:7:
         1192|     mergedValue =
         1193|       if isDefined then
             |       ^
         1194|         if type.merge ? v2 then

       … while evaluating the attribute 'values'
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:1186:9:
         1185|       {
         1186|         values = defsSorted;
             |         ^
         1187|         inherit (defsFiltered) highestPrio;

       … while evaluating a branch condition
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:1180:11:
         1179|           # Avoid sorting if we don't have to.
         1180|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |           ^
         1181|             sortProperties defsFiltered.values

       … while calling the 'any' builtin
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:1180:14:
         1179|           # Avoid sorting if we don't have to.
         1180|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |              ^
         1181|             sortProperties defsFiltered.values

       … while evaluating the attribute 'values'
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:1360:7:
         1359|     {
         1360|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1361|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:1360:16:
         1359|     {
         1360|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1361|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:1160:26:
         1159|         # Process mkMerge and mkIf properties.
         1160|         defsNormalized = concatMap (
             |                          ^
         1161|           m:

       … while calling anonymous lambda
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:1161:11:
         1160|         defsNormalized = concatMap (
         1161|           m:
             |           ^
         1162|           map (

       … while calling the 'map' builtin
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:1162:11:
         1161|           m:
         1162|           map (
             |           ^
         1163|             value:

       … while evaluating definitions from `/nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:1171:80:
         1170|               }
         1171|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1172|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:1311:5:
         1310|   dischargeProperties =
         1311|     def:
             |     ^
         1312|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:1312:5:
         1311|     def:
         1312|     if def._type or "" == "merge" then
             |     ^
         1313|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/modules.nix:805:21:
          804|             inherit (module) file;
          805|             inherit value;
             |                     ^
          806|           }) module.config

       … from call site
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/nixos/modules/system/activation/top-level.nix:81:26:
           80|   # Handle assertions and warnings
           81|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                          ^
           82|

       … while calling 'checkAssertWarn'
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/asserts.nix:193:27:
          192|   checkAssertWarn =
          193|     assertions: warnings: val:
             |                           ^
          194|     let

       … while evaluating a branch condition
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/asserts.nix:197:5:
          196|     in
          197|     if failedAssertions != [ ] then
             |     ^
          198|       throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"

       … while calling the 'map' builtin
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/asserts.nix:195:26:
          194|     let
          195|       failedAssertions = map (x: x.message) (filter (x: !x.assertion) assertions);
             |                          ^
          196|     in

       … while calling the 'filter' builtin
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/asserts.nix:195:46:
          194|     let
          195|       failedAssertions = map (x: x.message) (filter (x: !x.assertion) assertions);
             |                                              ^
          196|     in

       … while calling anonymous lambda
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/asserts.nix:195:54:
          194|     let
          195|       failedAssertions = map (x: x.message) (filter (x: !x.assertion) assertions);
             |                                                      ^
          196|     in

       … in the argument of the not operator
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/asserts.nix:195:58:
          194|     let
          195|       failedAssertions = map (x: x.message) (filter (x: !x.assertion) assertions);
             |                                                          ^
          196|     in

       … while evaluating the attribute 'assertion'
         at /nix/store/b3vb0izikm9845pzijawzf3n32mmrcna-source/nix/nixos-modules/assertions/nixos.nix:21:9:
           20|       {
           21|         assertion = (!channelsEn && nixFeature "flakes") -> (gitInst || gitEn);
             |         ^
           22|         message = ''

       … in the right operand of the IMPL (->) operator
         at /nix/store/b3vb0izikm9845pzijawzf3n32mmrcna-source/nix/nixos-modules/assertions/nixos.nix:21:58:
           20|       {
           21|         assertion = (!channelsEn && nixFeature "flakes") -> (gitInst || gitEn);
             |                                                          ^
           22|         message = ''

       … in the left operand of the OR (||) operator
         at /nix/store/b3vb0izikm9845pzijawzf3n32mmrcna-source/nix/nixos-modules/assertions/nixos.nix:21:70:
           20|       {
           21|         assertion = (!channelsEn && nixFeature "flakes") -> (gitInst || gitEn);
             |                                                                      ^
           22|         message = ''

       … from call site
         at /nix/store/b3vb0izikm9845pzijawzf3n32mmrcna-source/nix/nixos-modules/assertions/nixos.nix:7:13:
            6|   isInstalled = lib.trivial.flip builtins.elem packageNames;
            7|   gitInst = isInstalled "git";
             |             ^
            8|   gitEn = config.programs.git.enable;

       … while calling 'flip'
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/trivial.nix:326:11:
          325|   flip =
          326|     f: a: b:
             |           ^
          327|     f b a;

       … while calling the 'elem' builtin
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/trivial.nix:327:5:
          326|     f: a: b:
          327|     f b a;
             |     ^
          328|

       … while calling anonymous lambda
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/strings.nix:2006:5:
         2005|     in
         2006|     x: if isString x then parse x else x.pname or (parse x.name);
             |     ^
         2007|

       … from call site
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/strings.nix:2006:27:
         2005|     in
         2006|     x: if isString x then parse x else x.pname or (parse x.name);
             |                           ^
         2007|

       … while calling 'parse'
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/strings.nix:2004:15:
         2003|     let
         2004|       parse = drv: (parseDrvName drv).name;
             |               ^
         2005|     in

       … while calling the 'parseDrvName' builtin
         at /nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source/lib/strings.nix:2004:21:
         2003|     let
         2004|       parse = drv: (parseDrvName drv).name;
             |                     ^
         2005|     in

       … while evaluating the first argument passed to builtins.parseDrvName

       error: the string '/nix/store/bfjyx4bs5jmqrnfd5x35xaf4y4l568ja-podman-docker-compat-5.7.0' is not allowed to refer to a store path (such as '!out!rc79xpcbi6y0a4p48j3ilivbfsxbgyk9-podman-docker-compat-5.7.0.drv')
```

### Additional context

This worked for NixOS 25.05 configs & I found nothing in the release notes of 25.11.

### System metadata

(from the system building the new config)

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.05 (Warbler), 25.05.20251026.78e34d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/6dvf3k09y1gs9h4sisybvyqdxcyri8xb-source`

### Notify maintainers

@saschagrunert @vdemeester 

(PS: Mentioning the GitHub team like [here](https://github.blog/news-insights/introducing-team-mentions/) does not work for me, did I do something wrong?)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470432
