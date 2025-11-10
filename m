From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-cloud-sdk: components system rename warning
Date: Mon, 10 Nov 2025 19:00:53 +0000
Message-ID: <460430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460430
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When add components the following warning is produced:
```
evaluation warning: 'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'
```
Looks like it's related [to this line](https://github.com/NixOS/nixpkgs/blob/25a9ff6075a050210f8fc276a67d21399c90a797/pkgs/by-name/go/google-cloud-sdk/components.nix#L128):
```nix
 filterForSystem = builtins.filter (drv: builtins.elem system drv.meta.platforms);
```
Partial trace
```
building the system configuration...
evaluation warning: 'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'
error:
<trim>
       … while evaluating derivation 'google-cloud-sdk-537.0.0'
         whose name attribute is located at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'paths' of derivation 'google-cloud-sdk-537.0.0'
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/build-support/trivial-builders/default.nix:619:11:
          618|           inherit preferLocalBuild allowSubstitutes;
          619|           paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |           ^
          620|           passAsFile = [ "paths" ];

       … from call site
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/build-support/trivial-builders/default.nix:619:19:
          618|           inherit preferLocalBuild allowSubstitutes;
          619|           paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |                   ^
          620|           passAsFile = [ "paths" ];

       … while calling 'mapPaths'
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/build-support/trivial-builders/default.nix:599:12:
          598|       mapPaths =
          599|         f: paths:
             |            ^
          600|         map (

       … while calling the 'map' builtin
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/build-support/trivial-builders/default.nix:600:9:
          599|         f: paths:
          600|         map (
             |         ^
          601|           path:

       … while calling the 'filter' builtin
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/by-name/go/google-cloud-sdk/withExtraComponents.nix:42:6:
           41|   ]
           42|   ++ filterPreInstalled (findDepsRecursive (defaultComponents ++ comps_));
             |      ^
           43|

       … from call site
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/by-name/go/google-cloud-sdk/withExtraComponents.nix:42:26:
           41|   ]
           42|   ++ filterPreInstalled (findDepsRecursive (defaultComponents ++ comps_));
             |                          ^
           43|

       … while calling 'converge'
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/lib/fixed-points.nix:147:8:
          146|   converge =
          147|     f: x:
             |        ^
          148|     let

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/lib/fixed-points.nix:151:5:
          150|     in
          151|     if x' == x then x else converge f x';
             |     ^
          152|

       … from call site
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/lib/fixed-points.nix:149:12:
          148|     let
          149|       x' = f x;
             |            ^
          150|     in

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/by-name/go/google-cloud-sdk/withExtraComponents.nix:30:5:
           29|   findDepsRecursive = lib.converge (
           30|     drvs: lib.unique (drvs ++ (builtins.concatMap (drv: drv.dependencies) drvs))
             |     ^
           31|   );

       … while calling the 'foldl'' builtin
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/by-name/go/google-cloud-sdk/withExtraComponents.nix:30:11:
           29|   findDepsRecursive = lib.converge (
           30|     drvs: lib.unique (drvs ++ (builtins.concatMap (drv: drv.dependencies) drvs))
             |           ^
           31|   );

       … while calling the 'concatMap' builtin
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/by-name/go/google-cloud-sdk/withExtraComponents.nix:30:32:
           29|   findDepsRecursive = lib.converge (
           30|     drvs: lib.unique (drvs ++ (builtins.concatMap (drv: drv.dependencies) drvs))
             |                                ^
           31|   );

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/by-name/go/google-cloud-sdk/withExtraComponents.nix:30:52:
           29|   findDepsRecursive = lib.converge (
           30|     drvs: lib.unique (drvs ++ (builtins.concatMap (drv: drv.dependencies) drvs))
             |                                                    ^
           31|   );

       … while evaluating the attribute 'dependencies'
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/by-name/go/google-cloud-sdk/components.nix:183:9:
          182|       passthru = {
          183|         dependencies = filterForSystem dependencies;
             |         ^
          184|       };

       … while calling the 'filter' builtin
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/by-name/go/google-cloud-sdk/components.nix:183:24:
          182|       passthru = {
          183|         dependencies = filterForSystem dependencies;
             |                        ^
          184|       };

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/by-name/go/google-cloud-sdk/components.nix:128:38:
          127|   # Filter out dependencies not supported by current system
          128|   filterForSystem = builtins.filter (drv: builtins.elem system drv.meta.platforms);
             |                                      ^
          129|

       … while calling the 'elem' builtin
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/by-name/go/google-cloud-sdk/components.nix:128:43:
          127|   # Filter out dependencies not supported by current system
          128|   filterForSystem = builtins.filter (drv: builtins.elem system drv.meta.platforms);
             |                                           ^
          129|

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/top-level/aliases.nix:219:31:
          218|   mapAliases =
          219|     aliases: lib.mapAttrs (n: alias: removeRecurseForDerivations (checkInPkgs n alias)) aliases;
             |                               ^
          220|

       … from call site
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/top-level/aliases.nix:219:38:
          218|   mapAliases =
          219|     aliases: lib.mapAttrs (n: alias: removeRecurseForDerivations (checkInPkgs n alias)) aliases;
             |                                      ^
          220|

       … while calling 'removeRecurseForDerivations'
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/top-level/aliases.nix:26:5:
           25|   removeRecurseForDerivations =
           26|     alias:
             |     ^
           27|     if alias.recurseForDerivations or false then

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/top-level/aliases.nix:27:5:
           26|     alias:
           27|     if alias.recurseForDerivations or false then
             |     ^
           28|       lib.removeAttrs alias [ "recurseForDerivations" ]

       … from call site
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/top-level/aliases.nix:219:67:
          218|   mapAliases =
          219|     aliases: lib.mapAttrs (n: alias: removeRecurseForDerivations (checkInPkgs n alias)) aliases;
             |                                                                   ^
          220|

       … while calling 'checkInPkgs'
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/top-level/aliases.nix:215:8:
          214|   checkInPkgs =
          215|     n: alias:
             |        ^
          216|     if builtins.hasAttr n super then abort "Alias ${n} is still in all-packages.nix" else alias;

       … from call site
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/top-level/aliases.nix:1463:12:
         1462|   syndicate_utils = throw "'syndicate_utils' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
         1463|   system = warnAlias "'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'" stdenv.hostPlatform.system; # Converted to warning 2025-10-28
             |            ^
         1464|   t1lib = throw "'t1lib' has been removed as it was broken and unmaintained upstream."; # Added 2025-06-11

       … while calling 'warnAlias'
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/top-level/aliases.nix:224:10:
          223|   warnAlias =
          224|     msg: v:
             |          ^
          225|     if lib.isDerivation v then

       … while calling the 'warn' builtin
         at «github:NixOS/nixpkgs/b6a8526db03f735b89dd5ff348f53f752e7ddc8e?narHash=sha256-rXXuz51Bq7DHBlfIjN7jO8Bu3du5TV%2B3DSADBX7/9YQ%3D»/pkgs/top-level/aliases.nix:241:7:
          240|       # not common.
          241|       lib.warn msg v;
             |       ^
          242| in

       error: aborting to reveal stack trace of warning, as abort-on-warn is set
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths 'path:/home/kenny/src/nixos#nixosConfigurations."ke".config.system.build.toplevel' --option abort-on-warn true --show-trace --no-link' returned non-zero exit status 1.
```
### Steps to reproduce

Add something like the following to a configuration:
```nix
    (google-cloud-sdk.withExtraComponents (
      with pkgs.google-cloud-sdk.components; [
        config-connector
      ]
    ))
```
### Expected behaviour

Should not show a warning

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251108.b6a8526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.3`
 - nixpkgs: `/nix/store/js3h59i67va69xbf90pdvcabd0ddqkcg-source`
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/460430
