From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clickhouse: Fix service not restarting on config change
Date: Mon, 15 Jun 2026 17:28:54 +0000
Message-ID: <531790.rc3415338292@nixpkgs.nixlore.dev>
In-Reply-To: <531790.rc3415009117@nixpkgs.nixlore.dev>
References: <531790@nixpkgs.nixlore.dev> <531790.rc3415009117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531790#discussion_r3415338292
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
> @@ -127,6 +127,14 @@ in
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
>  
> +      # We generate fixed config file paths (names independent from content), so
> +      # we need `restartTriggers` to ensure they are used when their contents change.
> +      restartTriggers =

@thevar1able Only some settings are reloadable without server restart. The clickhouse docs seem to say which ones require which:

* https://clickhouse.com/docs/operations/settings/settings#merge_tree_use_v1_object_and_dynamic_serialization
  > Changing this setting takes affect only after server restart.

* https://kb.altinity.com/altinity-kb-setup-and-maintenance/altinity-kb-server-config-files/#settings--restart

  > * server settings (config.xml and config.d) changes require restart;
  > * user settings (users.xml and users.d) changes don’t require restart.
  >
  > But there are exceptions from those rules (see below).
  >
  > Server config (config.xml) sections which don’t require restart:
  > ...
  > User settings which require restart.
  >
  > ...
  >
  > See also `select * from system.settings where description ilike '%start%'`

That `select * from system.settings where description ilike '%start%'` sounds like one could automatically determine whether a restart is needed or not? That query seems pretty vague though.

A more reliable way seems to be the [`changeable_without_restart`](https://clickhouse.com/docs/operations/system-tables/server_settings#columns) column of the `system.server_settings` table.

So I guess using that we could write a custom way to restart.

That sounds like a good idea to me in general. Not sure I want to take the lead on that though, I'm not an expert in Clickhouse operations yet and only looked into this PR because I used Plausible which depends on Clickhouse and I noticed it didn't restart at all when I made config changes.
