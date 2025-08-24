From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/temporal: init module
Date: Sun, 24 Aug 2025 13:55:39 +0000
Message-ID: <436466.rc2296671137@nixpkgs.nixlore.dev>
In-Reply-To: <436466.patch.397d5560f235@nixpkgs.nixlore.dev>
References: <436466@nixpkgs.nixlore.dev> <436466.patch.397d5560f235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436466#discussion_r2296671137
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/temporal/default.nix b/nixos/modules/services/cluster/temporal/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +      settingsFormat.generate "temporal-server.yaml" cfg.settings;
> +
> +    systemd.services.temporal = {
> +      description = "Temporal server";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      inherit (cfg) restartIfChanged;
> +      environment = {

```suggestion
      restartTriggers = [ config.environment.etc."temporal/temporal-server.yaml".source ];
      environment = {
```
