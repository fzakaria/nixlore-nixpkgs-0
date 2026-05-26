From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matterjs-server: init at 0.7.1, nixos/matterjs-server: init
Date: Tue, 26 May 2026 12:49:55 +0000
Message-ID: <524144.rc3303736978@nixpkgs.nixlore.dev>
In-Reply-To: <524144.rc3303573135@nixpkgs.nixlore.dev>
References: <524144@nixpkgs.nixlore.dev> <524144.rc3303573135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524144#discussion_r3303736978
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matterjs-server.nix b/nixos/modules/services/home-automation/matterjs-server.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +    package = lib.mkPackageOption pkgs "matterjs-server" { };
> +
> +    listenAddress = lib.mkOption {
> +      type = lib.types.str;
> +      default = "127.0.0.1";
> +      description = "IP address the WebSocket API binds to.";
> +    };

The default of `0.0.0.0` throws a warning that it's listening on all interfaces and that you should change it.
