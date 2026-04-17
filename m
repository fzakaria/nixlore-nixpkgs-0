From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Fri, 17 Apr 2026 16:01:40 +0000
Message-ID: <509954.rc3101633416@nixpkgs.nixlore.dev>
In-Reply-To: <509954.rc3101571519@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.rc3101571519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3101633416
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -0,0 +1,125 @@
> [...]
> +  config = mkIf cfg.enable {
> +    # Upstream service: https://github.com/Unpackerr/unpackerr/blob/main/init/systemd/unpackerr.service
> +    systemd.services.unpackerr = {
> +      description = "Unpackerr - archive extraction daemon";
> +      wants = [ "network.target" ];
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      restartTriggers = [ "/var/lib/unpackerr/unpackerr.conf" ];

I thought you wanted the config to be copied to /var/lib? Shouldn't it restart when the config that is really used (/var/lib/unpackerr/unpackerr.conf) changes? For example if it was modified by something else. `configFile` is the path in the Nix store.
