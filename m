From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Tue, 19 Aug 2025 14:15:07 +0000
Message-ID: <430490.rc2285419467@nixpkgs.nixlore.dev>
In-Reply-To: <430490.patch.487e725463eb@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.patch.487e725463eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2285419467
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/service.nix b/pkgs/development/interpreters/php/service.nix
> @@ -0,0 +1,186 @@
> [...]
> +      error_log = "syslog";
> +      daemonize = false;
> +    };
> +
> +    process.argv = [
> +      "${cfg.package}/bin/php-fpm"
> +      "-y"
> +      configFile

The reload functionality is probably not useful, because `nixos-rebuild switch` will restart the service because of this line.
Looks like we'll need modular services to provide a fixed `environment.etc`-like path for this kind of config file.
