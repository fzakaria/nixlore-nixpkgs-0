From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/windmill: Fix database setup config + target unit
Date: Sat, 13 Sep 2025 11:41:04 +0000
Message-ID: <442367.rc2346447815@nixpkgs.nixlore.dev>
In-Reply-To: <442367.rc2345741916@nixpkgs.nixlore.dev>
References: <442367@nixpkgs.nixlore.dev> <442367.rc2345741916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442367#discussion_r2346447815
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/windmill.nix b/nixos/modules/services/web-apps/windmill.nix
> @@ -200,8 +246,9 @@ in
>  
>          windmill-worker-native = {
>            description = "Windmill worker native";
> -          after = [ "network.target" ] ++ lib.optional cfg.database.createLocally "postgresql.target";
> -          wantedBy = [ "multi-user.target" ];
> +          after = [ "network.target" ];
> +          wants = [ "windmill.target" ];

it is confusing indeed. the point here is to start the entire platform if one of the individual service parts are started (manually).

the correct and minimum required relationship is windmill.target -REQUIRES-> windmill-XXX.service, this is defined by the target definition itself. the target is started through wantedBy multi-user.target, the target then requires succesful windmill services start.


the wants relation above is _additionally_ starting the target from the other direction; starting windmill-XXX also starts the target. necessary to keep existing configurations compatible if explicit "systemctl start windmill-server.service" is somewhere configured.

**EDIT**; i'm going to remove the wants relationship on the target
~~the target must be started for the windmill-initdb service to be started, this should all be properly ordered within the same transaction triggered by "systemctl start windmill-server.service".~~

~~no, that doesn't mean windmill-server.service should require windmill.target because that would fail the individual service start if one of the other components fail (in case of custom setup). it's all complex if non-breaking changes (forward/backwards compatibility) are required 😅~~
