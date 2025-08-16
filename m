From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pilight: init at 0.1.1
Date: Sat, 16 Aug 2025 18:52:07 +0000
Message-ID: <434151.rc2280545180@nixpkgs.nixlore.dev>
In-Reply-To: <434151.patch.96800982d9f2@nixpkgs.nixlore.dev>
References: <434151@nixpkgs.nixlore.dev> <434151.patch.96800982d9f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434151#discussion_r2280545180
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pilight/default.nix b/pkgs/development/python-modules/pilight/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  postPatch = ''
> +    substituteInPlace pilight/test/test_client.py \
> +      --replace-fail "from mock import patch, call" "from unittest.mock import patch, call" \
> +      --replace-fail "pilight_client.isAlive()" "pilight_client.is_alive()"
> +  '';

Please send this upstream. Even if it does not get merged it might help a fork.
