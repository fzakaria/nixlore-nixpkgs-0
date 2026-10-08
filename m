From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 08 Oct 2026 21:13:04 +0000
Message-ID: <552103.c6069156197@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-6069156197
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethanolmethanol
thank you!

> Should I use the newly defined services.stalwart.recovery.enable? The official upgrade guide recommends against using systemd for the migration step, since auto restarts can obscure logs, so probably not.

i would highly recommend manually starting stalwart and watching its logs during migration, and only swapping over to the module when stateful information has been migrated

> As I understand it a lot of the export.json is important stateful stuff not defined in the nixos module options?

- `config.json` is the database config translated to 0.16+, you can put this into `services.stalwart.settings` or choose a different database, up to you!
- `export.json` has an NDJSON plan that provisions as much of the 0.15 settings onto the 0.16 instance in mostly[^1] the same way that `stalwart.provision` does it. converting this to `stalwart.provision` singletons/objects will take a bit of work

[^1]: both `migrate_v016` and `stalwart.provision` use `update` to modify singletons (the only way you can do that).
however, `migrate_v016` uses `create` to make objects, and thus its plan is not idempotent like the provisioning service is, which only uses `upsert` and `reconcile` operations for objects.
more about this on [the stalwart docs](https://stalw.art/docs/management/cli/apply/#how-it-works)

> Sorry for the wordy comment, but the lack of nixos-specific instructions for such a big migration makes the thought of going through with it kinda nerve-wracking. I'd appreciate if someone who's migrated successfully could share their nixos upgrade path! Any caveats?

no worries! migration is something that must be done carefully, and you provided quite a bit of detail on your processes, which is helpful!
i wish i could help further :( i ended up waiting until 0.16 to start using Stalwart due to frustrations with 0.15

> ```
> services.stalwart.provision.singletons.SpamSettings.spamFilterRulesUrl = "file://${config.services.stalwart.package.spam-filter}/spam-filter-rules.json.gz";
> services.stalwart.provision.objects.Application = {
>          reconcile = true;
>          match = [ "name" ];
>          objects.webui = { # TODO - find and use the proper object name such that the default webui is replaced
>            resourceUrl = "file://${config.services.stalwart.package.webui}/webui.zip";
>          };
>        };
> ```
note that the attribute name in `objects` is a "client ID" (terminology from `stalwart-cli`), and the server never actually sees it.
`stalwart-cli` translates references to client IDs (in this case, a reference would look like `"#webui"` as the value of an option that takes `Id< Application >`) into server IDs (these usually look like something along the lines of `a` or `i1obg3nkabaa`, depending on the object)
[`Application`](https://stalw.art/docs/ref/object/application/) has no `name` field, so you'll need to choose something else to match on. personally i'd go with `urlPrefix`, which should be pretty stable

> Finally, the wiki's new working config is very helpful! I have to say though, the sections 'Running behind reverse proxy', 'Mail aliases', 'Blocking mail sender address' and 'Sending from subaddresses' still use the old services.stalwart.settings syntax, which might confuse a few people.

i forgot that onny had updated the wiki, i'll go ahead and fix this
