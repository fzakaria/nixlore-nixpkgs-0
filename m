From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Tue, 11 Aug 2026 16:15:18 +0000
Message-ID: <511659.rc3759713504@nixpkgs.nixlore.dev>
In-Reply-To: <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3759713504
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,247 @@
> [...]
> +        SocketGroup = cfg.group;
> +      };
> +    };
> +
> +    systemd.services.kvrocks = {
> +      description = "Kvrocks - Distributed key value database";
> +      documentation = [ "https://kvrocks.apache.org/" ];
> +      wantedBy = [ "multi-user.target" ];

Omitting this when socket activated might lead to quicker boot times. Will start automatically once there is incoming traffic to the socket.
