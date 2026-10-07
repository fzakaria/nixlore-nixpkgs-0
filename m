From: "ethanolmethanol" <ethanolmethanol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 07 Oct 2026 21:21:05 +0000
Message-ID: <552103.c6047094258@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-6047094258
X-GitHub-Login: ethanolmethanol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi and thanks a lot for the hard work!

I've been watching this PR for a while, hoping to be able to finally migrate over to v0.16, and if I understand correctly (as suggested in [stalwart.md](https://github.com/NixOS/nixpkgs/blob/3c28927584e70c6d2b2e08f2acb7e97099680082/nixos/modules/services/mail/stalwart/stalwart.md), I have to follow the official upgrade path:

1. A Python helper script is run against the live v0.15.x server. It downloads the current settings and principals, converts them to the new format, and produces two files: config.json and export.json.

-> I've done that already thanks to the `migrate_v016` packaged python script bundled with `stalwart_0_16`

2. The v0.15.x server is stopped and its database is backed up.

-> I've yet to do but is straight forward: 
```bash
$ sudo systemctl stop stalwart
$ sudo cp -a /var/lib/stalwart /var/lib/stalwart.v015-backup
```

3. The v0.16 binary is started in recovery mode. On first start it detects the old data, wipes the pieces that are no longer compatible, migrates the spam classifier model, and comes up listening on a single HTTP port (8080) exposing the management API.

-> Should I use the newly defined `services.stalwart.recovery.enable`? The official upgrade guide recommends against using systemd for the migration step, since auto restarts can obscure logs, so probably not.

4. `stalwart-cli apply` replays export.json (and, optionally, any snapshots from the test deployment) against the recovery-mode server.

-> As I understand it a lot of the export.json is important stateful stuff not defined in the nixos module options?

5. Recovery mode is disabled, the service manager (systemd / init.d / Docker) is reconfigured to use the new config.json, and the server is restarted normally.

-> The new config.json is essentially just the rocksDB location, which the module already defines iirc, so that's already handled? I'm in the process of translating my former config over to the new module structure (stuff under `provision` with singletons and objects) which is then auto applied using `stalwart-cli` I assume?

Sorry for the wordy comment, but the lack of nixos-specific instructions for such a big migration makes the thought of going through with it kinda nerve-wracking. I'd appreciate if someone who's migrated successfully could share their nixos upgrade path! Any caveats?

Also, the old module had these default values:
```nix
          spam-filter.resource = lib.mkDefault "file://${cfg.package.spam-filter}/spam-filter.toml";
          webadmin =
            let
              hasHttpListener = builtins.any (listener: listener.protocol == "http") (
                lib.attrValues (cfg.settings.server.listener or { })
              );
            in
            {
              path = "/var/cache/${stalwartIdentifier}";
              resource = lib.mkIf hasHttpListener (lib.mkDefault "file://${cfg.package.webadmin}/webadmin.zip");
            };
 ```
 Which is cool since nixpkgs ships the webui and spamfilters. I tried adapting it for my 0.16 config, haven't tested it yet, but having similar 'default values' for provisioned configs would be nice imo:
 ```nix
 services.stalwart.provision.singletons.SpamSettings.spamFilterRulesUrl = "file://${config.services.stalwart.package.spam-filter}/spam-filter-rules.json.gz";
 services.stalwart.provision.objects.Application = {
          reconcile = true;
          match = [ "name" ];
          objects.webui = { # TODO - find and use the proper object name such that the default webui is replaced
            resourceUrl = "file://${config.services.stalwart.package.webui}/webui.zip";
          };
        };
 ```
 
 Finally, the wiki's new working config is very helpful! I have to say though, the sections 'Running behind reverse proxy', 'Mail aliases', 'Blocking mail sender address' and 'Sending from subaddresses' still use the old `services.stalwart.settings` syntax, which might confuse a few people.
 
 Cheers!
