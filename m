From: "rldp" <rldp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs (attribute 'antennas' missing)
Date: Thu, 30 Oct 2025 07:57:35 +0000
Message-ID: <456930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456930
X-GitHub-Login: rldp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

running the command

`nix-env --upgrade --show-trace`



### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
evaluation warning: darwin.iproute2mac has been renamed to iproute2mac
evaluation warning: 'dockerfile-language-server-nodejs' has been renamed to 'dockerfile-language-server'
evaluation warning: beets-stable was aliased to beets, since upstream releases are frequent nowadays
evaluation warning: beets-unstable was aliased to beets, since upstream releases are frequent nowadays
evaluation warning: 'f3d' now build with egl support by default, so `f3d_egl` is deprecated, consider using 'f3d' instead.
evaluation warning: beets-stable was aliased to beets, since upstream releases are frequent nowadays
evaluation warning: beets-unstable was aliased to beets, since upstream releases are frequent nowadays
evaluation warning: 'f3d' now build with egl support by default, so `f3d_egl` is deprecated, consider using 'f3d' instead.
evaluation warning: 'hsa-amd-aqlprofile-bin' has been replaced by 'aqlprofile'.
evaluation warning: windows.mingw_w64_pthreads is deprecated, windows.pthreads should be preferred
evaluation warning: darwin.iproute2mac has been renamed to iproute2mac
error:
       … while evaluating the attribute 'nixpkgs'

       … while evaluating the attribute 'nodePackages'
         at /nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs/pkgs/top-level/all-packages.nix:3312:3:
         3311|
         3312|   nodePackages = recurseIntoAttrs nodejs.pkgs;
             |   ^
         3313|

       … while evaluating the attribute 'antennas'

       … while calling anonymous lambda
         at /nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs/pkgs/development/node-packages/aliases.nix:31:10:
           30|     lib.mapAttrs (
           31|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |          ^
           32|     ) aliases;

       … from call site
         at /nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs/pkgs/development/node-packages/aliases.nix:31:17:
           30|     lib.mapAttrs (
           31|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |                 ^
           32|     ) aliases;

       … while calling 'removeDistribute'
         at /nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs/pkgs/development/node-packages/aliases.nix:21:22:
           20|   # sets from building on Hydra.
           21|   removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
             |                      ^
           22|

       … while evaluating a branch condition
         at /nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs/pkgs/development/node-packages/aliases.nix:21:29:
           20|   # sets from building on Hydra.
           21|   removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
             |                             ^
           22|

       … from call site
         at /nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs/pkgs/development/node-packages/aliases.nix:21:32:
           20|   # sets from building on Hydra.
           21|   removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
             |                                ^
           22|

       … while calling 'isDerivation'
         at /nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs/lib/attrsets.nix:1413:18:
         1412|   */
         1413|   isDerivation = value: value.type or null == "derivation";
             |                  ^
         1414|

       … from call site
         at /nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs/pkgs/development/node-packages/aliases.nix:31:35:
           30|     lib.mapAttrs (
           31|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |                                   ^
           32|     ) aliases;

       … while calling 'removeRecurseForDerivations'
         at /nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs/pkgs/development/node-packages/aliases.nix:13:5:
           12|   removeRecurseForDerivations =
           13|     alias:
             |     ^
           14|     if alias.recurseForDerivations or false then

       … while evaluating a branch condition
         at /nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs/pkgs/development/node-packages/aliases.nix:14:5:
           13|     alias:
           14|     if alias.recurseForDerivations or false then
             |     ^
           15|       lib.removeAttrs alias [ "recurseForDerivations" ]

       … from call site
         at /nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs/pkgs/development/node-packages/aliases.nix:31:64:
           30|     lib.mapAttrs (
           31|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |                                                                ^
           32|     ) aliases;

       … while calling 'checkInPkgs'
         at /nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs/pkgs/development/node-packages/aliases.nix:25:8:
           24|   checkInPkgs =
           25|     n: alias:
             |        ^
           26|     if builtins.hasAttr n super then throw "Alias ${n} is still in node-packages.nix" else alias;

       error: attribute 'antennas' missing
       at /nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs/pkgs/development/node-packages/aliases.nix:56:14:
           55|   "@zwave-js/server" = pkgs.zwave-js-server; # Added 2023-09-09
           56|   antennas = pkgs.antennas; # added 2023-07-30
             |              ^
           57|   inherit (pkgs) autoprefixer; # added 2024-06-25
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11pre883951.6a08e6bb4e46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - channels(oo): `"nixpkgs"`
 - nixpkgs: `/nix/store/sqfzxq0p44g9g3bdfx83z691pfvcgkq0-nixpkgs/nixpkgs`

### Notify maintainers

@aduh95

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456930
