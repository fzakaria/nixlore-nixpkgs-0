From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/windmill: Fix database setup config + target unit
Date: Sat, 13 Sep 2025 21:18:14 +0000
Message-ID: <442367.rc2346958439@nixpkgs.nixlore.dev>
In-Reply-To: <442367.rc2345741916@nixpkgs.nixlore.dev>
References: <442367@nixpkgs.nixlore.dev> <442367.rc2345741916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442367#discussion_r2346958439
X-GitHub-Login: happysalada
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

Either removing or changing this to wantedBy is fine by me.
