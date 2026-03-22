From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Sun, 22 Mar 2026 18:52:58 +0000
Message-ID: <442943.c4106779999@nixpkgs.nixlore.dev>
In-Reply-To: <442943@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#issuecomment-4106779999
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tragically, without a working example of how to translate from currently functional derivations to using Yarn/Berry incantations that I can use as reference, this PR is likely to languish without much further attention from me

Because, over past few moons I've dedicated an hour here-and-there, and few hours there-and-here, and have ran face first into all sorts of issues while operating under the expectation that yarn berry be at all similar

For example, I grabbed `yarn.lock` from [prettier/plugin-php](https://github.com/prettier/plugin-php) and tried using documented `yarn-berry-fetcher` helper
```bash
nix-shell -p yarn-berry.yarn-berry-fetcher
yarn-berry-fetcher prefetch yarn.lock
#> thread 'main' (10948) panicked at src/main.rs:147:14:
#> yarn.lock is not valid YAML. Are you trying to pass a yarn v1 lockfile?: Error { kind: SCANNER, problem: "mapping values are not allowed in this context", problem_mark: Mark { line: 14, column: 15 } }
#> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
... fine, whatever, looks like that helper is for a different version of Yarn than what's used by that plugin anyways I thought

So I tried doing some of the following

- `~/git/hub/NixOS/nixpkgs/wt/prettier-plugins-official/pkgs/by-name/pr/prettier/package.nix`
`````nix
/**
  # Example

  Prettier with plugins and Vim Home Manager configuration

  ```nix
  pkgs.prettier.override {
    plugins = with pkgs.prettier.plugins; [
      prettier-plugin-php
      prettier-plugin-pug
      prettier-plugin-ruby
      prettier-plugin-xml
      # ...
    ];
  }
  ```
*/
{
  config,
  fetchFromGitHub,
  lib,
  makeBinaryWrapper,
  nodejs,
  stdenv,
  versionCheckHook,
  yarn-berry,
  pkgs,
  plugins ? [ ],
}:
let
  /**
    # Example

    ```nix
    exportRelativePathOf (builtins.fromJSON "./package.json")
    =>
    lib/node_modules/prettier-plugin-toml/./lib/index.cjs
    ```

    # Type

    ```
    exportRelativePathOf :: AttrSet => String
    ```

    # Arguments

    packageJsonAttrs
    : Attribute set with shape similar to `package.json` file
  */
  ## Blame NodeJS
  exportRelativePathOf =
    let
      nodeExportAttrAddresses = [
        [ "main" ]
        [
          "exports"
          "."
          "default"
        ]
        [
          "exports"
          "."
        ]
        [
          "exports"
          "default"
        ]
        [ "exports" ]
      ];

      recAttrByPath =
        addresses: default: attrs:
        if builtins.length addresses == 0 then
          default
        else
          let
            addressNext = builtins.head addresses;
            addressesRemaning = lib.lists.drop 1 addresses;
          in
          lib.attrByPath addressNext (recAttrByPath addressesRemaning default attrs) attrs;
    in
    packageJsonAttrs:
    recAttrByPath nodeExportAttrAddresses (builtins.head (
      lib.attrByPath [ "prettier" "plugins" ] [ "null" ] packageJsonAttrs
    )) packageJsonAttrs;

  /**
    # Example

    ```nix
    nodeEntryPointOf pkgs.nodePackages.prettier-plugin-toml
    =>
    /nix/store/<NAR_HASH>-prettier-plugin-toml-<VERSION>/lib/node_modules/prettier-plugin-toml/./lib/index.cjs
    ```

    # Type

    ```
    nodeEntryPointOf :: AttrSet => String
    ```

    # Arguments

    plugin
    : Attribute set with `.packageName` and `.outPath` defined
  */
  nodeEntryPointOf =
    plugin:
    let
      pluginDir = "${plugin.outPath}/lib/node_modules/${plugin.packageName}";

      packageJsonAttrs = builtins.fromJSON (builtins.readFile "${pluginDir}/package.json");

      exportPath = exportRelativePathOf packageJsonAttrs;

      pathAbsoluteNaive = "${pluginDir}/${exportPath}";
      pathAbsoluteFallback = "${pluginDir}/${exportPath}.js";
    in
    if builtins.pathExists pathAbsoluteNaive then
      pathAbsoluteNaive
    else if builtins.pathExists pathAbsoluteFallback then
      pathAbsoluteFallback
    else
      lib.warn ''
        ${plugin.packageName}: error context, tried finding entry point under;
        pathAbsoluteNaive -> ${pathAbsoluteNaive}
        pathAbsoluteFallback -> ${pathAbsoluteFallback}
      '' throw ''${plugin.packageName}: does not provide parse-able entry point'';
in
stdenv.mkDerivation (finalAttrs: {
  pname = "prettier";
  version = "3.6.2";

  src = fetchFromGitHub {
    owner = "prettier";
    repo = "prettier";
    tag = finalAttrs.version;
    hash = "sha256-uMLRFBZP7/42R6nReONcb9/kVGCn3yGHLcLFajMZLmQ=";
  };

  missingHashes = ./missing-hashes.json;

  offlineCache = yarn-berry.fetchYarnBerryDeps {
    inherit (finalAttrs) src missingHashes;
    hash = "sha256-dpxzbtWyXsHS6tH6DJ9OqSsUSc+YqYeAPJYb95Qy5wQ=";
  };

  nativeBuildInputs = [
    makeBinaryWrapper
    yarn-berry
    yarn-berry.yarnBerryConfigHook
  ];

  installPhase = ''
    runHook preInstall

    yarn install --immutable
    yarn build --clean

    cp --recursive dist/prettier "$out"

    makeBinaryWrapper "${lib.getExe nodejs}" "$out/bin/prettier" \
      --add-flags "$out/bin/prettier.cjs"
  ''
  + lib.optionalString (builtins.length plugins > 0) ''
    wrapProgram $out/bin/prettier --add-flags "${
      builtins.concatStringsSep " " (lib.map (plugin: "--plugin=${nodeEntryPointOf plugin}") plugins)
    }";
  ''
  + ''
    runHook postInstall
  '';

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";

  passthru = {
    updateScript = ./update.sh;
    plugins = (import ./plugins {
      inherit
        config
        pkgs
        lib
        nodejs
        stdenv
        ;
    })
    //
    (import ./plugins.yarn {
      inherit
        fetchFromGitHub
        nodejs
        stdenv
        ;
      inherit (pkgs)
        fetchYarnDeps
        prettier
        yarnBuildHook
        yarnConfigHook
        yarnInstallHook
        ;
    });
  };

  meta = {
    changelog = "https://github.com/prettier/prettier/blob/${finalAttrs.version}/CHANGELOG.md";
    description = "Code formatter";
    homepage = "https://prettier.io/";
    license = lib.licenses.mit;
    mainProgram = "prettier";
    maintainers = with lib.maintainers; [
      l0b0
      S0AndS0
    ];
  };
})
`````

> Note; `passthru.plugins` is the main difference in above between what PR currently proposes and this comment's flailings x-)

- `~/git/hub/NixOS/nixpkgs/wt/prettier-plugins-official/pkgs/by-name/pr/prettier/plugins.yarn/default.nix`
```nix
{
  fetchFromGitHub,
  fetchYarnDeps,
  nodejs,
  prettier,
  stdenv,
  yarnBuildHook,
  yarnConfigHook,
  yarnInstallHook,
  ...
}:
{
  prettier-plugin-php = import ./prettier-plugin-php {
    inherit
      fetchFromGitHub
      fetchYarnDeps
      nodejs
      prettier
      stdenv
      yarnBuildHook
      yarnConfigHook
      yarnInstallHook
      ;
  };
}
```
- `~/git/hub/NixOS/nixpkgs/wt/prettier-plugins-official/pkgs/by-name/pr/prettier/plugins.yarn/prettier-plugin-php/default.nix`
```nix
{
  fetchFromGitHub,
  fetchYarnDeps,
  nodejs,
  prettier,
  stdenv,
  yarnBuildHook,
  yarnConfigHook,
  yarnInstallHook,
  ...
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "prettier-plugin-php";
  packageName = "@prettier/plugin-php";
  version = "0.24.0";

  src = fetchFromGitHub {
    owner = "prettier";
    repo = "plugin-php";
    tag = "v${finalAttrs.version}";
    hash = "sha256-u7cBqZI67/QTBp8YpLOgtZUZt/aJxknjGyT4OSTVZNM=";
  };

  yarnOfflineCache = fetchYarnDeps {
    yarnLock = finalAttrs.src + "/yarn.lock";
    hash = "sha256-Q8M4Mh0wQNmDkxtUr5bwyRiuFQTyGSGgkOVWhIien4s=";
  };

  buildPhase = ''
    runHook preBuild

    yarn --offline build

    runHook postBuild
  '';

  nativeBuildInputs = [
    yarnConfigHook
    yarnBuildHook
    yarnInstallHook
    nodejs
  ];

  meta = {
    description = "Prettier PHP Plugin";
    homepage = "https://github.com/prettier/prettier-php#readme";
    license = "MIT";
  };
})
```
... and for all that am popping errors such as
```
Executing versionCheckPhase
Did not find version 3.6.2 in the output of the command /nix/store/ys67bs5hs82nydci157s62zaf1zh9i7n-prettier-3.6.2/bin/prettier --version
[error] Cannot find package 'prettier' imported from {{storeDir}}/lib/node_modules/@prettier/plugin-php/src/index.mjs
```
I've tried overriding `versionCheckPhase` to an empty string, doing a `doCheck = false`, adding a `buildInputs = [ prettier ]` (even though that feels really dumb), and all led to same no-joy results

## Edits and updates

### 2026-03-23 01:31 UTC

Adding `yarnKeepDevDeps = true;` to `plugins.yarn/prettier-plugin-php/default.nix` seems to have resolved build issues :tada: and it seems to be okay to remove `buildPhase` too

> Reading the docs, and re-reading, then yelling at an LLM, touching some grass, and re-re-reading docs seems to be a winning combo x-}

Unless I am told otherwise, I may tackle switching things over _soon™_
