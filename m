From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: cannot use custom updater endpoints
Date: Wed, 19 Aug 2026 13:53:22 +0000
Message-ID: <519923.c5343118385@nixpkgs.nixlore.dev>
In-Reply-To: <519923@nixpkgs.nixlore.dev>
References: <519923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519923#issuecomment-5343118385
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, it's been some time. I've looked into this again, and the May override is outdated

It still applies the same two patches, but it matches minified bundle.js text. That text moves whenever Discord ships a new host, so the override dies on the next update

I switched to a small hook Discord loads before `bundle.js`. The hook patches those same two call sites when Node compiles the updater, so you don't have to chase webpack IDs after every release. Official endpoints stay on stock behavior. A custom `NEW_UPDATE_ENDPOINT` gets a user-data root and `allowObsoleteHost` when `SKIP_HOST_UPDATE` is set

OpenASAR still replaces `app.asar`, so this hook never runs there, patch OpenASAR's own `updater.js` and splash/index.js in the OpenASAR package instead

Linux `pkgs.discord` is a `buildFHSEnv` now. `overrideAttrs` on that wrapper cannot see resources/app.asar, so we patch `unwrappedDiscord` instead

Save this as say `discord-custom-updater-overlay.nix` next to your config and import it:

```nix
{
  pkgs,
  discordPackage ? pkgs.discord,
}:

let
  inherit (pkgs) asar writeText;

  updaterHook = writeText "updater-hook.js" ''
    "use strict";

    if (globalThis.__nixpkgsDiscordUpdaterHook) {
      return;
    }
    globalThis.__nixpkgsDiscordUpdaterHook = true;

    const Module = require("module");
    const origCompile = Module.prototype._compile;
    const official = "https://updates.discord.com/";

    Module.prototype._compile = function (content, filename) {
      if (typeof content !== "string") {
        return origCompile.call(this, content, filename);
      }

      if (
        !content.includes("getRootPath") &&
        !content.includes("startCurrentVersion")
      ) {
        return origCompile.call(this, content, filename);
      }

      content = content
        .replace(
          /rootPath=([\w$]+)\.getRootPath\(\),userDataPath=\1\.getUserData\(\);if\(null==rootPath\)return!1;/,
          `rootPath=$1.getRootPath()??(repositoryUrl!=="''${official}"?$1.getUserData():null),userDataPath=$1.getUserData();if(null==rootPath)return!1;`,
        )
        .replace(
          /await ([\w$]+)\.startCurrentVersion\(([\w$]+)\)(?!\s*\{)/,
          `await $1.startCurrentVersion($2,{allowObsoleteHost:bootstrapConstants.NEW_UPDATE_ENDPOINT!=="''${official}"&&appSettings.getSettings()?.get("SKIP_HOST_UPDATE")})`,
        )
        .replace(
          "const root_path = paths.getRootPath();",
          `const root_path = paths.getRootPath() ?? (repository_url !== "''${official}" ? paths.getUserData() : null);`,
        )
        .replace(
          "await inst.startCurrentVersion({});",
          `await inst.startCurrentVersion({}, { allowObsoleteHost: require("../Constants").NEW_UPDATE_ENDPOINT !== "''${official}" && settings.get("SKIP_HOST_UPDATE") });`,
        );

      return origCompile.call(this, content, filename);
    };
  '';

  updaterMain = writeText "updater-main.js" ''
    "use strict";
    require("./updater-hook.js");
    require("./bundle.js");
  '';

  injectHook = ''
    resources=""
    for d in "$out"/opt/*/resources; do
      if [ -d "$d" ]; then
        resources="$d"
        break
      fi
    done

    host_asar=""
    if [ -n "$resources" ] && [ -f "$resources/_app.asar" ]; then
      host_asar="$resources/_app.asar"
    elif [ -n "$resources" ] && [ -f "$resources/app.asar" ]; then
      host_asar="$resources/app.asar"
    fi

    if [ -z "$host_asar" ]; then
      echo "custom-updater: no packed app.asar; skipping"
    else
      unpack=app.asar.unpacked
      rm -rf "$unpack"
      ${asar}/bin/asar extract "$host_asar" "$unpack"
      if [ ! -f "$unpack/bundle.js" ]; then
        echo "custom-updater: asar has no bundle.js (OpenASAR?); skipping hook inject"
      else
        cp ${updaterHook} "$unpack/updater-hook.js"
        cp ${updaterMain} "$unpack/updater-main.js"
        substituteInPlace "$unpack/package.json" \
          --replace-fail '"main": "bundle.js"' '"main": "updater-main.js"'
        rm -f "$host_asar"
        ${asar}/bin/asar pack "$unpack" "$host_asar"
        echo "custom-updater: injected updater hook into $host_asar"
      fi
      rm -rf "$unpack"
    fi
  '';

  patchOpenasar =
    openasar:
    openasar.overrideAttrs (old: {
      postPatch = (old.postPatch or "") + ''
        substituteInPlace ./src/updater/updater.js \
          --replace-fail \
            "const root_path = paths.getRootPath();" \
            "const root_path = paths.getRootPath() ?? (repository_url !== 'https://updates.discord.com/' ? paths.getUserData() : null);"
        substituteInPlace ./src/splash/index.js \
          --replace-fail \
            "await inst.startCurrentVersion({});" \
            "await inst.startCurrentVersion({}, { allowObsoleteHost: require('../Constants').NEW_UPDATE_ENDPOINT !== 'https://updates.discord.com/' && settings.get('SKIP_HOST_UPDATE') });"
      '';
    });

  enableCustomUpdater =
    discordPkg:
    discordPkg.override {
      unwrappedDiscord = discordPkg.unwrappedDiscord.overrideAttrs (old: {
        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ asar ];
        postInstall = (old.postInstall or "") + injectHook;
      });
    };

in
{
  inherit enableCustomUpdater patchOpenasar;
  discord = enableCustomUpdater discordPackage;
}
```

Stock Discord:

```nix
let
  custom = import ./discord-custom-updater-overlay.nix { inherit pkgs; };
in
{
  environment.systemPackages = [
    (custom.enableCustomUpdater (pkgs.discord.override { disableUpdates = false; }))
  ];
}
```

With OpenASAR:

```nix
let
  custom = import ./discord-custom-updater-overlay.nix { inherit pkgs; };
in
{
  environment.systemPackages = [
    (custom.enableCustomUpdater (pkgs.discord.override {
      disableUpdates = false;
      withOpenASAR = true;
      openasar = custom.patchOpenasar pkgs.openasar;
    }))
  ];
}
```

Keep `SKIP_HOST_UPDATE` in `~/.config/discord/settings.json`. Without it, Discord still tries to replace the nix-store host
