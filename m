From: "rrvsh" <rrvsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/librechat: set explicit database name in default MONGO_URI
Date: Wed, 16 Sep 2026 01:08:26 +0000
Message-ID: <563584.rc4021614156@nixpkgs.nixlore.dev>
In-Reply-To: <563584.patch.92e39cc6bb26@nixpkgs.nixlore.dev>
References: <563584@nixpkgs.nixlore.dev> <563584.patch.92e39cc6bb26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563584#discussion_r4021614156
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -287,7 +286,7 @@ in
>  
>      users.groups.librechat = lib.mkIf (cfg.user == "librechat") { };
>  
> -    services.librechat.env.MONGO_URI = lib.mkIf cfg.enableLocalDB "mongodb://localhost:27017";
> +    services.librechat.env.MONGO_URI = lib.mkIf cfg.enableLocalDB "mongodb://localhost:27017/LibreChat";

could we instead have an additional option to have the database name be configurable to avoid breaking any setups on update?
