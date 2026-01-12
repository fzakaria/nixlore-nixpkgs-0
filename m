From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ryuldn: init at 0-unstable-2025-11-10
Date: Mon, 12 Jan 2026 18:04:02 +0000
Message-ID: <458646.rc2683328548@nixpkgs.nixlore.dev>
In-Reply-To: <458646.rc2682508232@nixpkgs.nixlore.dev>
References: <458646@nixpkgs.nixlore.dev> <458646.rc2682508232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458646#discussion_r2683328548
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ryuldn.nix b/nixos/modules/services/networking/ryuldn.nix
> @@ -0,0 +1,139 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    networking.firewall.allowedTCPPorts = [ cfg.settings.port ];
> +
> +    services.redis.servers.ryuldn = {
> +      enable = cfg.redis.enable;
> +      port = 0;
> +      save = [ ];
> +      settings.loadmodule = [ "${pkgs.redisjson}/lib/librejson.so" ];

Hey, this is the error that I get if I remove this
```diff
- settings.loadmodule = [ "${pkgs.redisjson}/lib/librejson.so" ];
```
```
StackExchange.Redis.RedisServerException: ERR unknown command 'JSON.SET', with args beginning with: 'games' '$' '[]'
   at NRedisStack.Auxiliary.ExecuteAsync(IDatabaseAsync db, SerializedCommand command)
   at NRedisStack.JsonCommandsAsync.SetAsync(RedisKey key, RedisValue path, RedisValue json, When when)
   at LanPlayServer.Stats.StatsDumper.DumpAll(IDictionary`2 games) in /build/source/Stats/StatsDumper.cs:line 191
   at LanPlayServer.LdnServer.BackgroundDumpTask() in /build/source/LdnServer/Server/LdnServer.BackgroundTasks.cs:line 37
```
