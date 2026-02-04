From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaiiu-immich-proxy: init at 0.1.0 and module
Date: Wed, 04 Feb 2026 00:27:54 +0000
Message-ID: <485983.rc2761624365@nixpkgs.nixlore.dev>
In-Reply-To: <485983.patch.55c36e5e7ddf@nixpkgs.nixlore.dev>
References: <485983@nixpkgs.nixlore.dev> <485983.patch.55c36e5e7ddf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485983#discussion_r2761624365
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/yaiiu-immich-proxy.nix b/nixos/modules/services/web-apps/yaiiu-immich-proxy.nix
> @@ -0,0 +1,85 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.yaiiu-immich-proxy = {
> +      description = "A proxy server that sits between iOS background upload extension and Immich server. It handles the conversion of raw photo data to the multipart/form-data format required by Immich API.";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment = {

We should follow https://github.com/NixOS/rfcs/pull/42 and allow any environment variable to be specified using a `freeformType`.
