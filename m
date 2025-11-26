From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netvisor: init at 0.11.1
Date: Wed, 26 Nov 2025 01:20:18 +0000
Message-ID: <460039.rc2562332226@nixpkgs.nixlore.dev>
In-Reply-To: <460039.rc2558070800@nixpkgs.nixlore.dev>
References: <460039@nixpkgs.nixlore.dev> <460039.rc2558070800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460039#discussion_r2562332226
X-GitHub-Login: rhoriguchi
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

I missed those options somehow. I'll test some more and then add them.
