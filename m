From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pam: enable lastlog2 import service if any pam service uses lastlog
Date: Wed, 13 Aug 2025 00:12:17 +0000
Message-ID: <432567.rc2271691001@nixpkgs.nixlore.dev>
In-Reply-To: <432567.patch.a1d47a4ca336@nixpkgs.nixlore.dev>
References: <432567@nixpkgs.nixlore.dev> <432567.patch.a1d47a4ca336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432567#discussion_r2271691001
X-GitHub-Login: Majiir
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

Instead of `config.security.pam.services`, this should be `enabledServices`.
