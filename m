From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tdarr: init module
Date: Thu, 05 Mar 2026 11:45:49 +0000
Message-ID: <495417.rc2889487465@nixpkgs.nixlore.dev>
In-Reply-To: <495417.patch.e2f3c268656a@nixpkgs.nixlore.dev>
References: <495417@nixpkgs.nixlore.dev> <495417.patch.e2f3c268656a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495417#discussion_r2889487465
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tdarr/default.nix b/nixos/modules/services/misc/tdarr/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  config = lib.mkIf (cfg.enable || cfg.server.enable || cfg.nodes != { }) {
> +    users.users.${cfg.user} = {
> +      isSystemUser = true;
> +      group = cfg.group;
> +      home = cfg.dataDir;
> +      createHome = true;
> +    };
> +    users.groups.${cfg.group} = { };

The user and group should probably only be created when it's called "tdarr", otherwise it wouldn't be possible to reuse an existing user.
