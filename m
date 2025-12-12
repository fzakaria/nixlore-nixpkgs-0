From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/reaction: init
Date: Fri, 12 Dec 2025 11:41:38 +0000
Message-ID: <468019.rc2613925671@nixpkgs.nixlore.dev>
In-Reply-To: <468019.patch.10c4b77c91b5@nixpkgs.nixlore.dev>
References: <468019@nixpkgs.nixlore.dev> <468019.patch.10c4b77c91b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468019#discussion_r2613925671
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
> @@ -0,0 +1,194 @@
> [...]
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        partOf = lib.optionals cfg.stopForFirewall [ "firewall.service" ];
> +        path = [ pkgs.iptables ];
> +        unitConfig.ConditionCapability = "CAP_NET_ADMIN";
> +        serviceConfig = {
> +          Type = "simple";
> +          User = if (!cfg.runAsRoot) then "reaction" else "root";

Can't afford to use `DynamicUser` here because lots of usecases of reaction require giving permissions to the service or the user.
