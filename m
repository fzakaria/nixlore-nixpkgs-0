From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victoriatraces: init at 0.2.0
Date: Wed, 10 Sep 2025 17:38:17 +0000
Message-ID: <441750.rc2337472933@nixpkgs.nixlore.dev>
In-Reply-To: <441750.patch.44fe5c8ee055@nixpkgs.nixlore.dev>
References: <441750@nixpkgs.nixlore.dev> <441750.patch.44fe5c8ee055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441750#discussion_r2337472933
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

i think this should be spil into a `listenAddress` and a port option. Because usually people dont talk about TCP addresses and the port being distinct from the address/interface being listened on (and there even is a `lib.types.port` now).
