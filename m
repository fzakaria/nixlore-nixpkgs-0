From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec-firewall-bouncer: Fix missing systemd dependencies to firewall services
Date: Sun, 08 Feb 2026 03:36:22 +0000
Message-ID: <476651.rc2778449080@nixpkgs.nixlore.dev>
In-Reply-To: <476651.patch.e931ac1f0a9c@nixpkgs.nixlore.dev>
References: <476651@nixpkgs.nixlore.dev> <476651.patch.e931ac1f0a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476651#discussion_r2778449080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
> @@ -306,17 +306,25 @@ in
> [...]
>              wantedBy = [ "multi-user.target" ];
> -            after = [ "network.target" ] ++ (lib.optional config.services.crowdsec.enable "crowdsec.service");
> +            partOf =
> +              (lib.optional isNftables "nftables.service") ++ (lib.optional isIptables "firewall.service");
> +            after =
> +              (lib.optional isNftables "nftables.service")
> +              ++ (lib.optional isIptables "firewall.service")
> +              ++ (lib.optional config.services.crowdsec.enable "crowdsec.service");

```suggestion
              lib.optional isNftables "nftables.service" ++ lib.optional isIptables "firewall.service";
            after =
              lib.optional isNftables "nftables.service"
              ++ lib.optional isIptables "firewall.service"
              ++ lib.optional config.services.crowdsec.enable "crowdsec.service";
```
those are all optional
