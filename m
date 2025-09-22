From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/grafana: `declarativePlugins` doesn't work with a read-only nix store
Date: Mon, 22 Sep 2025 10:52:22 +0000
Message-ID: <445194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445194
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I'm using microvm.nix and thus mounting /nix read-only, the `declarativePlugins` option doesn't seem to work with a read-only store, I don't see the plugins installed and I see Grafana complaining in the logs.
I thought I could ignore the errors (classic Nix RO) but the apps aren't showing, so here we are.

### Steps to reproduce

1. Have a read-only /nix-store
2. Attempt to use `declarativePlugins`

### Expected behaviour

Plugins should initialize and work, use dataDir if necessary

### Screenshots

_No response_

### Relevant log output

```console
grafana-start[989]: logger=plugins.registration t=2025-09-22T03:28:04.986463858-07:00 level=error msg="Could not register plugin" pluginId=table error="plugin table is already registered"
grafana-start[989]: logger=plugins.initialization t=2025-09-22T03:28:04.986954712-07:00 level=error msg="Could not initialize plugin" pluginId=table error="plugin table is already registered"
grafana-start[989]: logger=plugin.backgroundinstaller t=2025-09-22T03:28:05.718195091-07:00 level=error msg="Failed to install plugin" pluginId=grafana-pyroscope-app version= error="failed to extract plugin archive: mkdir /nix/store/3ciby1jlz8bi2fw9aqsmrww6wkr3afdl-grafana-plugins/grafana-pyroscope-app: read-only file system"
grafana-start[989]: logger=plugin.backgroundinstaller t=2025-09-22T03:28:05.894242144-07:00 level=error msg="Failed to install plugin" pluginId=grafana-exploretraces-app version= error="failed to extract plugin archive: mkdir /nix/store/3ciby1jlz8bi2fw9aqsmrww6wkr3afdl-grafana-plugins/grafana-exploretraces-app: read-only file system"
grafana-start[989]: logger=plugin.backgroundinstaller t=2025-09-22T03:28:06.20001381-07:00 level=error msg="Failed to install plugin" pluginId=grafana-metricsdrilldown-app version= error="failed to extract plugin archive: unlinkat /nix/store/3ciby1jlz8bi2fw9aqsmrww6wkr3afdl-grafana-plugins/grafana-metricsdrilldown-app: read-only file system"
grafana-start[989]: logger=plugin.backgroundinstaller t=2025-09-22T03:28:06.461257578-07:00 level=error msg="Failed to install plugin" pluginId=grafana-lokiexplore-app version= error="failed to extract plugin archive: unlinkat /nix/store/3ciby1jlz8bi2fw9aqsmrww6wkr3afdl-grafana-plugins/grafana-lokiexplore-app: read-only file system"
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.46, NixOS, 25.05 (Warbler), 25.05.20250920.b2a3852`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/lqh77v3g5x9ais0wxagnibrw3sjw2019-source`

### Notify maintainers

@Ma27 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445194
