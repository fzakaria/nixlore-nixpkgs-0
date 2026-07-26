From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sun, 26 Jul 2026 03:42:01 +0000
Message-ID: <545814.rc3651676953@nixpkgs.nixlore.dev>
In-Reply-To: <545814.rc3651588628@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.rc3651588628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3651676953
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
> @@ -0,0 +1,188 @@
> [...]
> +      documentation = [ "https://freenet.org/" ];
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment = cfg.environment;
> +      serviceConfig = {
> +        ExecStart = lib.escapeShellArgs command;
> +        User = cfg.user;

You probably want to use `/etc/freenet-core` as the config directory, in which case you can use ConfigurationDirectory= to have systemd create it for you
