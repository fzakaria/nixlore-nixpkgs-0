From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Mon, 29 Jun 2026 20:25:36 +0000
Message-ID: <535319.rc3494506092@nixpkgs.nixlore.dev>
In-Reply-To: <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3494506092
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -496,489 +656,315 @@ in
> [...]
> +              };
> +            };
> 
> -      systemd.packages = [ cfg.package ];
> +            crowdsec = {
> +              description = "CrowdSec Security Engine";
> +              wantedBy = [ "multi-user.target" ];
> +              wants = [ "network-online.target" ];

```suggestion
              wants = [
                "network-online.target"
                "crowdsec-setup.service"
              ];
```

Without this, a `systemctl start crowdsec.service` will not start `crowdsec-setup.service`
