From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lark-oapi: init at 1.6.8
Date: Sun, 14 Jun 2026 13:51:29 +0000
Message-ID: <531542.rc3409638776@nixpkgs.nixlore.dev>
In-Reply-To: <531542.rc3409380120@nixpkgs.nixlore.dev>
References: <531542@nixpkgs.nixlore.dev> <531542.rc3409380120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531542#discussion_r3409638776
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pycryptodome
> +    websockets
> +    httpx
> +  ];
> +
> +  # websockets in nixpkgs is 16.0 but wheel metadata says <16
> +  # Remove from metadata check but keep in dependencies
> +  pythonRemoveDeps = [ "websockets" ];

Changed to `pythonRelaxDeps = [ "websockets" ]`. Confirmed websockets 16.0 compatibility — the Hermes Agent Feishu message gateway has been running against it without issues.
