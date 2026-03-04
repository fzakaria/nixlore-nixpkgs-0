From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tdarr: init module
Date: Wed, 04 Mar 2026 04:44:25 +0000
Message-ID: <495417.rc2881768737@nixpkgs.nixlore.dev>
In-Reply-To: <495417.rc2881155874@nixpkgs.nixlore.dev>
References: <495417@nixpkgs.nixlore.dev> <495417.rc2881155874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495417#discussion_r2881768737
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tdarr/server.nix b/nixos/modules/services/misc/tdarr/server.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +    systemd.services.tdarr-server = {
> +      description = "Tdarr Server";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment = {
> +        serverPort = toString cfg.server.serverPort;
> +        webUIPort = toString cfg.server.webUIPort;

Alright, tested this, we do need toStrnig here
