From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tdarr: init module
Date: Thu, 05 Mar 2026 11:53:21 +0000
Message-ID: <495417.rc2889522291@nixpkgs.nixlore.dev>
In-Reply-To: <495417.rc2889487465@nixpkgs.nixlore.dev>
References: <495417@nixpkgs.nixlore.dev> <495417.rc2889487465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495417#discussion_r2889522291
X-GitHub-Login: Mistyttm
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

Oh that's actually a good call, thanks for catching that, I think it would have annoyed me if I left that and didn't realise. I'll make sure to add some logic there
