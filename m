From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pilight: init at 0.1.1
Date: Mon, 18 Aug 2025 01:38:34 +0000
Message-ID: <434151.rc2281127124@nixpkgs.nixlore.dev>
In-Reply-To: <434151.rc2280545180@nixpkgs.nixlore.dev>
References: <434151@nixpkgs.nixlore.dev> <434151.rc2280545180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434151#discussion_r2281127124
X-GitHub-Login: JamieMagee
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

https://github.com/DavidLP/pilight/pull/7
