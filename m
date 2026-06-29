From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Mon, 29 Jun 2026 20:35:24 +0000
Message-ID: <535319.rc3494554722@nixpkgs.nixlore.dev>
In-Reply-To: <535319.patch.00a417135df1@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.patch.00a417135df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3494554722
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
> @@ -220,135 +223,67 @@ in
> [...]
> -              LoadCredential =
> -                if (cfg.registerBouncer.enable) then
> -                  "API_KEY_FILE:${apiKeyFile}"
> -                else if (cfg.secrets.apiKeyPath != null) then
> -                  "API_KEY_FILE:${cfg.secrets.apiKeyPath}"
> -                else
> -                  null;
> +              StateDirectory = "crowdsec-firewall-bouncer-register crowdsec";

```suggestion
              ReadWritePaths = [
                "/var/lib/crowdsec"
                "/var/lib/crowdsec-firewall-bouncer-register"
              ];
```

Since those are now managed by systemd-tmpfiles, we cannot (and should not) use `StateDirectory`.
