From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netvisor: init at 0.11.1
Date: Wed, 26 Nov 2025 01:17:04 +0000
Message-ID: <460039.rc2562321003@nixpkgs.nixlore.dev>
In-Reply-To: <460039.rc2558066981@nixpkgs.nixlore.dev>
References: <460039@nixpkgs.nixlore.dev> <460039.rc2558066981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460039#discussion_r2562321003
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netvisor.nix b/nixos/modules/services/monitoring/netvisor.nix
> @@ -0,0 +1,334 @@
> [...]
> +    disable-registration = cfg.server.disableRegistration;
> +    database-url = cfg.server.database.connectionUrl;
> +    log-level = cfg.server.logLevel;
> +  };
> +
> +  daemonArgs = lib.cli.toGNUCommandLineShell { } (
> +    {
> +      server-target = cfg.daemon.serverTarget;

Updated

So the way `toGNUCommandLineShell` works is that it create out of every parameter a `--KEY VALUE` option. If you have a single character key it will create `-K VALUE`.
