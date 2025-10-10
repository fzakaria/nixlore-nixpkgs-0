From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Fri, 10 Oct 2025 06:09:40 +0000
Message-ID: <440513.rc2418594270@nixpkgs.nixlore.dev>
In-Reply-To: <440513.rc2418312171@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.rc2418312171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2418594270
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/gunicorn/default.nix b/nixos/modules/services/web-servers/gunicorn/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +          message = "Socket mode can only be set for the UNIX socket type.";
> +        }
> +      ]) cfg.instances
> +    );
> +
> +    systemd.services = mapToUnits (inst: {
> +      after = [ "network.target" ];
> +      wantedBy = lib.optional (inst.socket.type != "unix") "multi-user.target";

Will include this in the patchset as well
