From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sat, 15 Aug 2026 20:18:13 +0000
Message-ID: <490985.c5304053746@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-5304053746
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the code that I removed for the plugins:

- - - 

**Located under the `services.traefik.install.settings` submodule**
```nix
# TODO make sure this properly replaces `mkIf` statement as intended
experimental.localPlugins = mkOption {
  default =
    default=
      lib.listToAttrs (
        map (
          plugin: lib.nameValuePair plugin.plugin { inherit (plugin) moduleName; }
        ) cfg.localPluginPackages
      );
  defaultText = literalExpression ''
    default=
      lib.listToAttrs (
        map (
          plugin: lib.nameValuePair plugin.plugin { inherit (plugin) moduleName; }
        ) config.services.traefik.localPluginPackages
      );
  '';
  example = {
    "wasm-plugin-name".settings = {
      envs = [ "SECRET_ENV" ];
      mounts = [ "/path/to/mount" ];
    };
  };
  description = ''
    Local plugins allow you to use plugins from a local directory, without publishing them to the Traefik plugin catalog.

    ::: {.note}
    By default, this will create an attribute set from the option `cfg.localPluginPackages`. To add a plugin from a package, use that option instead.
    :::
  '';
};
```


**Located at `services.traefik.localPluginPackages`**
```nix
localPluginPackages = mkOption {
  default = [ ];
  type = listOf package;
  example = literalExpression ''
    [
      pkgs.geoblock
      pkgs.fetchTraefikPlugin
      {
        plugin = "plugindemo";
        owner = "traefik";
        version = "0.2.2";
        hash = "sha256-6MuKVvtHUtWuibjUMZknOEklzaHQUjRYHvXdP2QqE6c=";
      }
    ];
  '';
  description = ''
    List of plugin packages to be added to the `localPlugins` attribute in the install configuration.

    These plugins can be packaged in Nixpkgs, or [fetched directly](#module-services-traefik-plugins-custom)
  '';
};
```

**Add to `config`**
```nix
warnings =
  # TODO check for functionality as intended
  # TODO does/can this show where the definition location is (i.e. what file of the user's config)?
  ++ optional (!(builtins.all (plugin: plugin._isTraefikPlugin or false) cfg.localPluginPackages)) ''
    Some of the Traefik local plugins in 'services.traefik.localPluginPackages' may be misconfigured.
    The following paths are built from derivations that do not have the '_isTraefikPlugin' attribute set to 'true':
    - ${
      concatMapStringsSep "\n- " (badPlugin: badPlugin.outPath) (
        filter (plugin: !plugin._isTraefikPlugin or false) cfg.localPluginPackages
      )
    }
  '';
  ```

**Add to tmpfiles settings**
```nix
# Symlink package directories (in the nix store) to the `plugins-local` folder
# This path is hard coded, and should be placed in the working directory of the process running the Traefik binary.
# TODO What happens to old symlinks? it appears they would just pile up indefinitely.
(mkIf (cfg.localPluginPackages != [ ]) {
  "${cfg.dataDir}/plugins-local"."L+" = {
    argument = toString (
      pkgs.symlinkJoin {
        name = "traefik-plugins";
        paths = cfg.localPluginPackages;
      }
    );
  };
})
```

- - - 

# NixOS Manual:

```json
  "module-services-traefik-plugins": [
    "index.html#module-services-traefik-plugins"
  ],
  "module-services-traefik-plugins-custom": [
    "index.html#module-services-traefik-plugins-custom"
  ],
```

## Plugins {#module-services-traefik-plugins}

When using the structured `settings` configuration options, the Traefik module
supports [plugins][upstream-3]. Plugins in Traefik are an additional routing
configuration source and can programatically set up routes and proxies.

The {option}`services.traefik.localPluginPackages` option takes in a list of derivations
that contain Traefik plugins. Some plugins are available in the package set, and
can be called directly from `pkgs`. The example below sets up `geoblock`, a
Traefik plugin that blocks connections from a given list of countries based on
the client's IP address, to block all connections not coming from the Netherlands.

```nix
{
  services.traefik = {
    plugins = [ pkgs.geoblock ];
    install.settings.entryPoints.websecure.http.middlewares = "my-geoblock";
    routing.settings.http.middlewares.my-geoblock.plugin.geoblock.countries = [ "NL" ];
  };
}
```

### Custom Plugins {#module-services-traefik-plugins-custom}

Plugins that are not currently packaged in Nixpkgs can also be added to the
{option}`services.traefik.localPluginPackages` option after being built with the
`fetchTraefikPlugin` builder. See the [Nixpkgs manual section on
`fetchTraefikPlugin`][fetcher] for more information on the available options.

```nix
{
  services.traefik.localPluginPackages = [
    (pkgs.fetchTraefikPlugin {
      plugin = "traefik";
      owner = "plugindemo";
      version = "v0.2.2";
      hash = "";
    })
  ];
}
```

For plugins not found in `plugins.traefik.io`, simply use the
[`lib.fileset.toSource` library function][fileset] to build a derivation from a path to a
local plugin. The module will generate a warning mentioning that the local plugin
may be misconfigured, but it can be safely ignored, or removed by updating the
derivation to include the `_isTraefikPlugin` attribute.

```nix
{
  services.traefik.localPluginPackages = [
    (
      (lib.fileset.toSource {
        root = ./my-plugin;
        fileset = ./my-plugin;
      })
      # Supress Traefik module warning.
      # Don't forget to ensure that ./my-plugin has an appropriate
      # directory structure as expected by Traefik.
      // {
        _isTraefikPlugin = true;
      }
    )
  ];
}
```

[fetcher]: https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-fetchers-fetchtraefikplugin
[fileset]: https://nixos.org/manual/nixpkgs/stable/#function-library-lib.fileset.toSource

- - - 

And some todo list items:


### Future PRs
- [ ] `localPluginPackages` do not currently have any tests associated with them. I believe it's up to @jackrosenberg as the creator of the plugins interface
  - The `pangolin` module acts as the de facto test for the purposes of this already large PR. Direct tests could be implemented in a further PR
- [ ] creation and auto-updating of a `traefikPlugins` package set, see https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4037987602
- [X] The section of the traefik docs uses the non-existent `example-author/example` plugin - should this be changed to `traefik/plugindemo` as well?
- [X] Change `fetchTraefikPlugin` docs example to fetch the [traefik demo plugin](https://github.com/traefik/plugindemo)
