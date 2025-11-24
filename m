From: "mayanayza" <mayanayza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netvisor: init at 0.11.1
Date: Mon, 24 Nov 2025 23:52:45 +0000
Message-ID: <460039.rc2558066981@nixpkgs.nixlore.dev>
In-Reply-To: <460039.patch.ec0041e93204@nixpkgs.nixlore.dev>
References: <460039@nixpkgs.nixlore.dev> <460039.patch.ec0041e93204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460039#discussion_r2558066981
X-GitHub-Login: mayanayza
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

This should just be server-url = cfg.daemon.serverUrl, as server-target and server-port were removed in v0.10.0.

I'm not familiar enough with NixOS to know how these all get mapped in, so maybe there's something that needs to get changed upstream to account for this as well.
