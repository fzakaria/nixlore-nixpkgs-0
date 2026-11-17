From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Tue, 17 Nov 2026 23:23:15 +0000
Message-ID: <552103.rc4607151695@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4607151695
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,218 @@
> [...]
> +        wantedBy = [ "multi-user.target" ];
> +        partOf = [ "stalwart.service" ];
> +        after = [ "stalwart.service" ];
> +        bindsTo = [ "stalwart.service" ];
> +        serviceConfig = {
> +          Type = "oneshot";
> +          LoadCredential = config.systemd.services.stalwart.serviceConfig.LoadCredential;
> +          TimeoutSec = cfg.timeout;

This should only be set, when cfg.timeout is not null, otherwise `stalwart-provision.service` will log to its journal:
```
Failed to parse TimeoutSec= parameter, ignoring:
```
