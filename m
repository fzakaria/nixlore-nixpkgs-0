From: "katrineLundager" <katrineLundager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/home-assistant - link to ui-lovelace.yaml is not created when using lovelaceConfigFile from configuration.nix
Date: Sat, 12 Sep 2026 21:05:05 +0000
Message-ID: <562692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562692
X-GitHub-Login: katrineLundager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When I create dashboard content in the nix configuration file a link to ui-lovelace.yaml is created in /var/lib/hass/:

      lovelace.dashboards.nixos-lovelace = {
        mode = "yaml";
        filename = "ui-lovelace.yaml";
        title = "Energy_new";
        icon = "mdi:view-dashboard";
        show_in_sidebar = true;
      };

When I instead define it in a config file next to configuration.nix and refer to it like this:

      lovelaceConfigFile = ./home-assistant-dashboard.yaml;

no link in /var/lib/hass/ is created.

I think these lines should handle both if the configFile is used or if the config is defined in the nix configuration file:

So instead of this:

https://github.com/NixOS/nixpkgs/blob/f013ac6a99f2f9565ebce78cc81c5e2a3493e81a/nixos/modules/services/home-automation/home-assistant.nix#L963

do this (I haven't tested anything):

      + (optionalString (cfg.lovelaceConfig != null || cfg.lovelaceConfigFile != null) copyLovelaceConfig)

### Steps to reproduce

configuration.nix:
```nix
    services.home-assistant = {
      enable = true;
      extraComponents = [
        "met"
          "isal"
          "forecast_solar"
          "sma"
      ];

      customLovelaceModules = with pkgs.home-assistant-custom-lovelace-modules; [
        apexcharts-card
      ];
  
      /* THIS WORKS:
      lovelaceConfig = {
        title = "My Home";
        views = [{
          title = "Energy";
          path = "energy";
          cards = [
          { type = "markdown"; title = "Test Card"; content = "# Dashboard is working!"; }
          { type = "entities"; title = "All entities"; entities = []; }
          ];
        }];
      };*/
  
      # THIS DOES NOT WORK:
      lovelaceConfigFile = ./home-assistant-dashboard.yaml;
  
     config = {
        default_config = {};
        lovelace.dashboards.nixos-lovelace = {
          mode = "yaml";
          filename = "ui-lovelace.yaml";
          title = "Energy_new";
          icon = "mdi:view-dashboard";
          show_in_sidebar = true;
        };
     };
  
    };
```
home-assistant-dashboard.yaml:
```yaml
  title: My Home
  views:
    - title: Energy
      path: energy
      cards:
        - type: markdown
          title: Test Card
          content: >
            # Dashboard is working!
  
            If you can see this, the YAML dashboard is loading correctly.
  
            The problem is with apexcharts-card or the nordpool entity.
  
        - type: entities
          title: All entities
          entities: []
````

### Expected behaviour

A link shows up in var/lib/hass:

 sudo ls -l /var/lib/hass

total 1736
drwx------ 4 hass hass    4096 12 sep 20:32 blueprints
lrwxrwxrwx 1 hass hass      38 12 sep 22:15 configuration.yaml -> /etc/home-assistant/configuration.yaml
drwx------ 2 hass hass    4096 12 sep 22:09 custom_components
drwx------ 2 hass hass    4096 12 sep 20:41 deps
-rw------- 1 hass hass   24339 12 sep 22:44 home-assistant.log
-rw------- 1 hass hass   13237 12 sep 22:09 home-assistant.log.1
-rw------- 1 hass hass       0 12 sep 22:16 home-assistant.log.fault
-rw------- 1 hass hass 1191936 12 sep 22:15 home-assistant_v2.db
-rw------- 1 hass hass   32768 12 sep 22:45 home-assistant_v2.db-shm
-rw------- 1 hass hass  490312 12 sep 22:45 home-assistant_v2.db-wal
drwx------ 2 hass hass    4096 12 sep 20:32 tts
**lrwxrwxrwx 1 hass hass      36 12 sep 22:15 ui-lovelace.yaml -> /etc/home-assistant/ui-lovelace.yaml**

And content is shown in the dashboard:

https://github.com/user-attachments/assets/3ebd2a82-13e7-420b-bf27-1fac3295724c

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.20260603.6b31628`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/snzg7swkp0vsd2qch9izsbmxnyb13ca0-source`

### Notify maintainers

@mweinelt, @SuperSandro2000, @JamieMagee,
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562692
