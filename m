From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] dotnet: april 2026 releases
Date: Sun, 19 Apr 2026 01:40:03 +0000
Message-ID: <504538.c4274945346@nixpkgs.nixlore.dev>
In-Reply-To: <504538@nixpkgs.nixlore.dev>
References: <504538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504538#issuecomment-4274945346
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to break all usage of dotnet when cross compiling.
```
$ git checkout e82de8a65a4fdf467348b2e9fb858393b9d7edf6
HEAD is now at e82de8a65a4f jjui: 0.10.2 -> 0.10.3 (#511104)
$ nix-instantiate --eval -A pkgsCross.aarch64-multiplatform.dotnetCorePackages
{ addNuGetDeps = <CODE>; ...; systemToDotnetRid = <CODE>; }
$ git checkout e8e2791a8779cf171c1b49b639efc0901aa88557
HEAD is now at e8e2791a8779 dotnet: april 2026 releases (#504538)
$ nix-instantiate --eval -A pkgsCross.aarch64-multiplatform.dotnetCorePackages
error:
       … while evaluating an expression to select 'type' on it
         at /mnt/persist/plaintext/home/colin/dev/3rd/nixpkgs/lib/attrsets.nix:1412:25:
         1411|   */
         1412|   isDerivation = value: value.type or null == "derivation";
             |                         ^
         1413|

       … while evaluating value
         at /mnt/persist/plaintext/home/colin/dev/3rd/nixpkgs/lib/attrsets.nix:1412:25:
         1411|   */
         1412|   isDerivation = value: value.type or null == "derivation";
             |                         ^
         1413|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: infinite recursion encountered
       at /mnt/persist/plaintext/home/colin/dev/3rd/nixpkgs/pkgs/top-level/all-packages.nix:451:3:
          450|
          451|   dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet { });
             |   ^
          452|
```
for a more concrete example: `nix-instantiate -A pkgsCross.aarch64-multiplatform.marksman` (which previously `eval`'d, even if the result of building it was incorrect).

full trace
<pre>
$ nix-instantiate --eval -A pkgsCross.aarch64-multiplatform.dotnetCorePackages --show-trace
error:
       … while calling 'merge'
         at pkgs/top-level/splice.nix:36:15:
           35|       merge =
           36|         name: defaultValue:
             |               ^
           37|         let

       … from call site
         at pkgs/top-level/splice.nix:62:12:
           61|         # on to splice them together.
           62|         if lib.isDerivation defaultValue then
             |            ^
           63|           augmentedValue // lib.genAttrs outputNames (out: outputSplice.${out})

       … while calling 'isDerivation'
         at lib/attrsets.nix:1412:18:
         1411|   */
         1412|   isDerivation = value: value.type or null == "derivation";
             |                  ^
         1413|

       … while evaluating an expression to select 'type' on it
         at lib/attrsets.nix:1412:25:
         1411|   */
         1412|   isDerivation = value: value.type or null == "derivation";
             |                         ^
         1413|

       … while evaluating value
         at lib/attrsets.nix:1412:25:
         1411|   */
         1412|   isDerivation = value: value.type or null == "derivation";
             |                         ^
         1413|

       … from call site
         at pkgs/top-level/all-packages.nix:451:24:
          450|
          451|   dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet { });
             |                        ^
          452|

       … while calling 'recurseIntoAttrs'
         at lib/attrsets.nix:2199:22:
         2198|   */
         2199|   recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
             |                      ^
         2200|

       … while evaluating attrs
         at lib/attrsets.nix:2199:29:
         2198|   */
         2199|   recurseIntoAttrs = attrs: attrs // { recurseForDerivations = true; };
             |                             ^
         2200|

       … from call site
         at pkgs/top-level/all-packages.nix:451:42:
          450|
          451|   dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet { });
             |                                          ^
          452|

       … while calling 'callPackageWith'
         at lib/customisation.nix:275:19:
          274|   callPackageWith =
          275|     autoArgs: fn: args:
             |                   ^
          276|     let

       … while calling a functor (an attribute set with a '__functor' attribute)
         at lib/customisation.nix:333:7:
          332|     if missingArgs == { } then
          333|       makeOverridable f allArgs
             |       ^
          334|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … from call site
         at lib/trivial.nix:1081:5:
         1080|     # TODO: Should we add call-time "type" checking like built in?
         1081|     __functor = self: f;
             |     ^
         1082|     __functionArgs = args;

       … while calling anonymous lambda
         at lib/customisation.nix:177:7:
          176|     decorate (
          177|       origArgs:
             |       ^
          178|       let

       … while calling the 'isAttrs' builtin
         at lib/customisation.nix:198:10:
          197|       in
          198|       if isAttrs result then
             |          ^
          199|         result

       … from call site
         at lib/customisation.nix:179:18:
          178|       let
          179|         result = f origArgs;
             |                  ^
          180|

       … while calling anonymous lambda
         at pkgs/development/compilers/dotnet/default.nix:8:1:
            7| */
            8| {
             | ^
            9|   lib,

       … while evaluating pkgs
         at pkgs/development/compilers/dotnet/default.nix:130:1:
          129| in
          130| pkgs
             | ^
          131|

       … from call site
         at pkgs/development/compilers/dotnet/default.nix:120:10:
          119|       }
          120|       // lib.mergeAttrsList [
             |          ^
          121|         dotnet_6

       … while calling 'mergeAttrsList'
         at lib/attrsets.nix:1608:5:
         1607|   mergeAttrsList =
         1608|     list:
             |     ^
         1609|     let

       … from call site
         at lib/attrsets.nix:1627:7:
         1626|     else
         1627|       binaryMerge 0 (length list);
             |       ^
         1628|

       … while calling 'binaryMerge'
         at lib/attrsets.nix:1613:16:
         1612|       binaryMerge =
         1613|         start: end:
             |                ^
         1614|         # assert start < end; # Invariant

       … from call site
         at lib/attrsets.nix:1618:11:
         1617|           # The invariant is satisfied because each half will have at least 1 element
         1618|           binaryMerge start (start + (end - start) / 2) // binaryMerge (start + (end - start) / 2) end
             |           ^
         1619|         else

       … while calling 'binaryMerge'
         at lib/attrsets.nix:1613:16:
         1612|       binaryMerge =
         1613|         start: end:
             |                ^
         1614|         # assert start < end; # Invariant

       … from call site
         at lib/attrsets.nix:1618:11:
         1617|           # The invariant is satisfied because each half will have at least 1 element
         1618|           binaryMerge start (start + (end - start) / 2) // binaryMerge (start + (end - start) / 2) end
             |           ^
         1619|         else

       … while calling 'binaryMerge'
         at lib/attrsets.nix:1613:16:
         1612|       binaryMerge =
         1613|         start: end:
             |                ^
         1614|         # assert start < end; # Invariant

       … while calling the 'elemAt' builtin
         at lib/attrsets.nix:1621:11:
         1620|           # Otherwise there will be exactly 1 element due to the invariant, in which case we just return it directly
         1621|           elemAt list start;
             |           ^
         1622|     in

       … from call site
         at pkgs/development/compilers/dotnet/default.nix:86:20:
           85|       let
           86|         dotnet_6 = callPackage ./dotnet.nix {
             |                    ^
           87|           channel = "6.0";

       … while calling 'callPackageWith'
         at lib/customisation.nix:275:19:
          274|   callPackageWith =
          275|     autoArgs: fn: args:
             |                   ^
          276|     let

       … while evaluating missingArgs
         at lib/customisation.nix:332:8:
          331|     in
          332|     if missingArgs == { } then
             |        ^
          333|       makeOverridable f allArgs

       … from call site
         at lib/customisation.nix:289:11:
          288|         (
          289|           filterAttrs (name: value: !value)
             |           ^
          290|             # Filter out arguments that would be passed

       … while calling 'filterAttrs'
         at lib/attrsets.nix:662:23:
          661|   */
          662|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                       ^
          663|

       … while calling the 'removeAttrs' builtin
         at lib/attrsets.nix:662:28:
          661|   */
          662|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          663|

       … while evaluating the first argument passed to builtins.removeAttrs

       … while calling the 'removeAttrs' builtin
         at lib/customisation.nix:291:14:
          290|             # Filter out arguments that would be passed
          291|             (removeAttrs fargs (attrNames allArgs))
             |              ^
          292|         );

       … while evaluating the second argument passed to builtins.removeAttrs

       … while calling the 'attrNames' builtin
         at lib/customisation.nix:291:33:
          290|             # Filter out arguments that would be passed
          291|             (removeAttrs fargs (attrNames allArgs))
             |                                 ^
          292|         );

       … while evaluating the argument passed to builtins.attrNames

       … while calling the 'intersectAttrs' builtin
         at lib/customisation.nix:282:17:
          281|       # This includes automatic ones and ones passed explicitly
          282|       allArgs = intersectAttrs fargs autoArgs // args;
             |                 ^
          283|

       … while evaluating the second argument passed to builtins.intersectAttrs

       … while evaluating extra
         at pkgs/top-level/splice.nix:124:57:
          123|
          124|   newScope = extra: lib.callPackageWith (pkgsForCall // extra);
             |                                                         ^
          125|

       … while evaluating spliced0
         at lib/customisation.nix:747:35:
          746|       };
          747|       spliced = extra spliced0 // spliced0 // keep self;
             |                                   ^
          748|       self = f self // {

       … from call site
         at lib/customisation.nix:739:18:
          738|     let
          739|       spliced0 = splicePackages {
             |                  ^
          740|         pkgsBuildBuild = otherSplices.selfBuildBuild;

       … while calling 'splicePackages'
         at pkgs/top-level/splice.nix:74:5:
           73|   splicePackages =
           74|     {
             |     ^
           75|       pkgsBuildBuild,

       … from call site
         at pkgs/top-level/splice.nix:82:28:
           81|     }@args:
           82|     if actuallySplice then spliceReal (renameCrossIndexFrom "pkgs" args) else pkgsHostTarget;
             |                            ^
           83|

       … while calling 'spliceReal'
         at pkgs/top-level/splice.nix:24:5:
           23|   spliceReal =
           24|     inputs:
             |     ^
           25|     let

       … while calling the 'mapAttrs' builtin
         at pkgs/top-level/splice.nix:71:5:
           70|     in
           71|     mapAttrs merge mash;
             |     ^
           72|

       … while evaluating the second argument passed to builtins.mapAttrs

       … while evaluating the attribute 'buildTarget'
         at lib/customisation.nix:939:5:
          938|     buildHost = x."${prefix}BuildHost";
          939|     buildTarget = x."${prefix}BuildTarget";
             |     ^
          940|     hostHost = x."${prefix}HostHost";

       … while evaluating the attribute 'pkgsBuildTarget'
         at lib/customisation.nix:742:9:
          741|         pkgsBuildHost = otherSplices.selfBuildHost;
          742|         pkgsBuildTarget = otherSplices.selfBuildTarget;
             |         ^
          743|         pkgsHostHost = otherSplices.selfHostHost;

       … while evaluating the attribute 'selfBuildTarget'
         at pkgs/top-level/splice.nix:155:7:
          154|       selfBuildHost = lib.attrByPath (split "pkgsBuildHost") bad pkgs;
          155|       selfBuildTarget = lib.attrByPath (split "pkgsBuildTarget") bad pkgs;
             |       ^
          156|       selfHostHost = lib.attrByPath (split "pkgsHostHost") bad pkgs;

       … from call site
         at pkgs/top-level/splice.nix:155:25:
          154|       selfBuildHost = lib.attrByPath (split "pkgsBuildHost") bad pkgs;
          155|       selfBuildTarget = lib.attrByPath (split "pkgsBuildTarget") bad pkgs;
             |                         ^
          156|       selfHostHost = lib.attrByPath (split "pkgsHostHost") bad pkgs;

       … while calling 'attrByPath'
         at lib/attrsets.nix:88:24:
           87|   attrByPath =
           88|     attrPath: default: set:
             |                        ^
           89|     let

       … from call site
         at lib/attrsets.nix:105:5:
          104|     in
          105|     attrByPath' 0 set;
             |     ^
          106|

       … while calling 'attrByPath''
         at lib/attrsets.nix:92:12:
           91|       attrByPath' =
           92|         n: s:
             |            ^
           93|         (

       … from call site
         at lib/attrsets.nix:101:35:
          100|               in
          101|               if s ? ${attr} then attrByPath' (n + 1) s.${attr} else default
             |                                   ^
          102|             )

       … while calling 'attrByPath''
         at lib/attrsets.nix:92:12:
           91|       attrByPath' =
           92|         n: s:
             |            ^
           93|         (

       … from call site
         at lib/attrsets.nix:101:35:
          100|               in
          101|               if s ? ${attr} then attrByPath' (n + 1) s.${attr} else default
             |                                   ^
          102|             )

       … while calling 'attrByPath''
         at lib/attrsets.nix:92:12:
           91|       attrByPath' =
           92|         n: s:
             |            ^
           93|         (

       … while evaluating s
         at lib/attrsets.nix:95:13:
           94|           if n == lenAttrPath then
           95|             s
             |             ^
           96|           else

       … while evaluating the attribute 'dotnetCorePackages'
         at pkgs/top-level/all-packages.nix:451:3:
          450|
          451|   dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet { });
             |   ^
          452|

       (55 duplicate frames omitted)

       error: infinite recursion encountered
       at pkgs/top-level/all-packages.nix:451:3:
          450|
          451|   dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet { });
             |   ^
          452|
</pre>
