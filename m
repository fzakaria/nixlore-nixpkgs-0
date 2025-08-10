From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pam: switch to lastlog2
Date: Sun, 10 Aug 2025 16:57:47 +0000
Message-ID: <429203.rc2265362172@nixpkgs.nixlore.dev>
In-Reply-To: <429203.rc2265312365@nixpkgs.nixlore.dev>
References: <429203@nixpkgs.nixlore.dev> <429203.rc2265312365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429203#discussion_r2265362172
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2311,6 +2311,12 @@ in
> [...]
>      environment.etc = lib.mapAttrs' makePAMService enabledServices;
>  
> +    systemd = lib.optionalAttrs config.security.pam.services.login.updateWtmp {
> +      tmpfiles.packages = [ pkgs.util-linux.lastlog ]; # /lib/tmpfiles.d/lastlog2-tmpfiles.conf
> +      services.lastlog2-import.enable = true;
> +      packages = [ pkgs.util-linux.lastlog ]; # lib/systemd/system/lastlog2-import.service
> +    };
> +

Proposed https://github.com/NixOS/nixpkgs/pull/432567 as a fix, waiting for builds to finish before undrafting.
