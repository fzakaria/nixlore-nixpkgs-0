From: "RossBrunton" <RossBrunton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/matrix-appservice-discord: `nodeAppDir` missing error after update to 26.05
Date: Wed, 03 Jun 2026 16:32:15 +0000
Message-ID: <527654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527654
X-GitHub-Login: RossBrunton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

After updating my system to NixOS 26.05 and rebuilding, I started to receive this error:

```
error:
       … while calling the 'head' builtin
         at «github:NixOS/nixpkgs/b51242d7d43689db2f3be91bd05d5b24fbb469c4?narHash=sha256-K5sT4jTpGs15ADhviMKNBH38REpPf5Q6mM1%2BN6cArVE%3D»/lib/attrsets.nix:1712:13:
         1711|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1712|             head values
             |             ^
         1713|           else

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/b51242d7d43689db2f3be91bd05d5b24fbb469c4?narHash=sha256-K5sT4jTpGs15ADhviMKNBH38REpPf5Q6mM1%2BN6cArVE%3D»/lib/modules.nix:1167:7:
         1166|     // {
         1167|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1168|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.matrix-appservice-discord.serviceConfig':

       … while evaluating definitions from `/nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source/nixos/modules/services/matrix/appservice-discord.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'nodeAppDir' missing
       at «github:NixOS/nixpkgs/b51242d7d43689db2f3be91bd05d5b24fbb469c4?narHash=sha256-K5sT4jTpGs15ADhviMKNBH38REpPf5Q6mM1%2BN6cArVE%3D»/nixos/modules/services/matrix/appservice-discord.nix:1
47:46:
          146|         PrivateTmp = true;
          147|         WorkingDirectory = "${cfg.package}/${cfg.package.passthru.nodeAppDir}";
             |                                              ^
          148|         StateDirectory = baseNameOf dataDir;
```

The error pointing to this line here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/matrix/appservice-discord.nix#L147

Having a look through the history of the package, it looks like this could have been caused by https://github.com/NixOS/nixpkgs/pull/493048 given that the package structure has changed, but I don't know enough about the NodeJS internals to debug further.

### Steps to reproduce

The relevant module in my configuration is this:

```nix
{ config, pkgs, ... }: rec {
  age.secrets.discord_bridge = {
    (redacted)
  };

  services.matrix-synapse.settings.app_service_config_files = [
    "/var/lib/matrix-synapse/discord-registration.yaml"
  ];

  nixpkgs.config.permittedInsecurePackages = [
    "nodejs-20.20.2"
    "nodejs-slim-20.20.2"
    "nodejs-20.20.2-source"
  ];

  services.matrix-appservice-discord = {
    enable = true;
    #package = pkgs.matrix-appservice-discord;
    environmentFile = config.age.secrets.discord_bridge.path;
    port = 9105;
    settings = {
      bridge = {
        domain = (redacted);
        homeserverUrl = (redacted);
        enableSelfServiceBridging = true;
        disablePresence = true;
      };
      auth = { usePrivilegedIntents = true; };
      ghosts.usernamePattern = ":username";
    };
  };
}
```

### Expected behaviour

System rebuild completes and the Discord bridge is operational.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.82, NixOS, 25.11 (Xantusia), 25.11.20260429.755f5aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"agenix, nixos-23.11"`
 - nixpkgs: `/nix/store/ds6zw8983xm46y10dq7aswqkgmry968q-source`


### Notify maintainers

@pacien  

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527654
