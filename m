From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lark-oapi: init at 1.6.8
Date: Sun, 14 Jun 2026 10:21:17 +0000
Message-ID: <531542.rc3409380120@nixpkgs.nixlore.dev>
In-Reply-To: <531542.patch.154a3f4b142d@nixpkgs.nixlore.dev>
References: <531542@nixpkgs.nixlore.dev> <531542.patch.154a3f4b142d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531542#discussion_r3409380120
X-GitHub-Login: acid-bong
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

as an alternative, you can use `pythonRelaxDeps` to only remove version restrictions: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
(have you checked that websockets-16 works?)
