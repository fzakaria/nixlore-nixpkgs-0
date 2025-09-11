From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victoriatraces: init at 0.2.0
Date: Thu, 11 Sep 2025 13:46:59 +0000
Message-ID: <441750.rc2340953574@nixpkgs.nixlore.dev>
In-Reply-To: <441750.rc2337472933@nixpkgs.nixlore.dev>
References: <441750@nixpkgs.nixlore.dev> <441750.rc2337472933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441750#discussion_r2340953574
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriatraces.nix b/nixos/modules/services/databases/victoriatraces.nix
> @@ -0,0 +1,173 @@
> [...]
> +    "-httpAuth.password=file://%d/basic_auth_password"
> +  ];
> +in
> +{
> +  options.services.victoriatraces = {
> +    enable = mkEnableOption "VictoriaTraces is an open source distributed traces storage and query engine from VictoriaMetrics";
> +    package = mkPackageOption pkgs "victoriatraces" { };
> +    listenAddress = mkOption {

Soon (TM) https://github.com/NixOS/nixpkgs/pull/440943 btw
i'd imagine most ppl wanting to change either the listen interface or the port (and it would be more in line with other modules throughout nixos, reducing the double configuration need) but its also trivially possible to support both like
```
listenAddress = if cfg.listenAddress != null then cfg.listenAddress else "${cfg.listenInterface}:${cfg.listenPort}";
```
