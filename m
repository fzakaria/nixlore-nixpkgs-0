From: "jamerrq" <jamerrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stockfish: init at 5.2.0
Date: Sat, 29 Aug 2026 23:08:16 +0000
Message-ID: <434628.rc3887916427@nixpkgs.nixlore.dev>
In-Reply-To: <434628.rc3610471158@nixpkgs.nixlore.dev>
References: <434628@nixpkgs.nixlore.dev> <434628.rc3610471158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434628#discussion_r3887916427
X-GitHub-Login: jamerrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stockfish/default.nix b/pkgs/development/python-modules/stockfish/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-h2QSfABDSqhbf8ocBkgA5+qQe7NibM1LWD8OkRsBQHA=";
> +  };
> +
> +  patches = [ ./setup.patch ];

version 5.2.0 dropped `setup.py` for a `pyproject.toml` with `dependencies = []` and pytest confined to a `dev` extra. i dropped the obsolete file.
