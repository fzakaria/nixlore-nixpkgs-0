From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pam: enable lastlog2 import service if any pam service uses lastlog
Date: Wed, 13 Aug 2025 14:29:10 +0000
Message-ID: <432567.rc2273654490@nixpkgs.nixlore.dev>
In-Reply-To: <432567.rc2271691001@nixpkgs.nixlore.dev>
References: <432567@nixpkgs.nixlore.dev> <432567.rc2271691001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432567#discussion_r2273654490
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2311,11 +2311,14 @@ in
> [...]
> -    systemd = lib.optionalAttrs config.security.pam.services.login.updateWtmp {
> -      tmpfiles.packages = [ pkgs.util-linux.lastlog ]; # /lib/tmpfiles.d/lastlog2-tmpfiles.conf
> -      services.lastlog2-import.enable = true;
> -      packages = [ pkgs.util-linux.lastlog ]; # lib/systemd/system/lastlog2-import.service
> -    };
> +    systemd =
> +      lib.optionalAttrs
> +        (lib.any (service: service.updateWtmp) (lib.attrValues config.security.pam.services))

fair enough. I'll draft a change to `enabledServices`, your reasoning is valid. But i don't think the current state is catastrophically broken, so this time we can wait for you to thoroughly review and discuss the changes.
