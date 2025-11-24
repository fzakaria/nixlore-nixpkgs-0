From: "mayanayza" <mayanayza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netvisor: init at 0.11.1
Date: Mon, 24 Nov 2025 23:55:38 +0000
Message-ID: <460039.rc2558070800@nixpkgs.nixlore.dev>
In-Reply-To: <460039.patch.ec0041e93204@nixpkgs.nixlore.dev>
References: <460039@nixpkgs.nixlore.dev> <460039.patch.ec0041e93204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460039#discussion_r2558070800
X-GitHub-Login: mayanayza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netvisor.nix b/nixos/modules/services/monitoring/netvisor.nix
> @@ -0,0 +1,334 @@
> [...]
> +
> +  package = cfg.package.override {
> +    public_server_hostname = cfg.server.publicHostname;
> +    public_server_port = cfg.server.publicPort;
> +  };
> +
> +  serverArgs = lib.cli.toGNUCommandLineShell { } {
> +    server-port = cfg.server.port;

Server also needs a public-url param.

I noticed that there are optional args for the daemon; there are a few server optional args that should be added for users who want OIDC and SMTP features. More details below

https://github.com/mayanayza/netvisor/blob/main/docs/CONFIGURATION.md#server-configuration
