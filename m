From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Tue, 01 Sep 2026 20:20:48 +0000
Message-ID: <548899.rc3908081308@nixpkgs.nixlore.dev>
In-Reply-To: <548899.patch.f52c54933a30@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.patch.f52c54933a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3908081308
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/loops-server.nix b/nixos/modules/services/web-apps/loops-server.nix
> @@ -0,0 +1,516 @@
> [...]
> +      extraGroups = lib.optional cfg.redis.createLocally "redis-loops-server";
> +    };
> +    users.groups.loops = lib.mkIf (cfg.group == "loops") { };
> +
> +    environment.systemPackages = [ loops-manage ];
> +
> +    # Enable NGINX to access our phpfpm-socket.
> +    users.users."${config.services.nginx.user}".extraGroups = [ cfg.group ];

this shouldn't be unconditional
