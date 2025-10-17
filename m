From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Fri, 17 Oct 2025 02:26:23 +0000
Message-ID: <440513.rc2438044642@nixpkgs.nixlore.dev>
In-Reply-To: <440513.rc2418287398@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.rc2418287398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2438044642
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/gunicorn/instance-options.nix b/nixos/modules/services/web-servers/gunicorn/instance-options.nix
> @@ -0,0 +1,114 @@
> [...]
> +        "tcp"
> +      ];
> +      default = "unix";
> +      description = "Socket type: 'unix' or 'tcp'.";
> +    };
> +
> +    socket.address = lib.mkOption {
> +      type = lib.types.str;

Actually, that should have stayed a `str`, to also accept TCP sockets. Reverting.
