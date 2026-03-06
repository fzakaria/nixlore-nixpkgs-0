From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tdarr: init module
Date: Fri, 06 Mar 2026 20:42:45 +0000
Message-ID: <495417.rc2897771015@nixpkgs.nixlore.dev>
In-Reply-To: <495417.patch.e2f3c268656a@nixpkgs.nixlore.dev>
References: <495417@nixpkgs.nixlore.dev> <495417.patch.e2f3c268656a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495417#discussion_r2897771015
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tdarr/default.nix b/nixos/modules/services/misc/tdarr/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  config = lib.mkIf (cfg.enable || cfg.server.enable || cfg.nodes != { }) {
> +    users.users.${cfg.user} = lib.mkIf (cfg.user == "tdarr" && cfg.group == "tdarr") {
> +      isSystemUser = true;
> +      group = cfg.group;
> +      home = cfg.dataDir;
> +      createHome = true;
> +    };
> +    users.groups.${cfg.group} = lib.mkIf (cfg.user == "tdarr" && cfg.group == "tdarr") { };

I think I would prefer this:
```suggestion
    users.users.tdarr = lib.mkIf (cfg.user == "tdarr") {
      isSystemUser = true;
      group = cfg.group;
      home = cfg.dataDir;
      createHome = true;
    };
    users.groups.tdarr = lib.mkIf (cfg.group == "tdarr") { };
```
